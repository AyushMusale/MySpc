import { Redis } from "@upstash/redis";
import { createHash, timingSafeEqual } from "crypto";

export const redis = new Redis({
  url: process.env.UPSTASH_REDIS_REST_URL as string,
  token: process.env.UPSTASH_REDIS_REST_TOKEN as string,
});

const OTP_PREFIX = "otp:";
const OTP_ATTEMPTS_PREFIX = "otp:attempts:";
const OTP_TTL_SECONDS = 5 * 60; // 5 minutes
const MAX_OTP_ATTEMPTS = 5;

const getOtpHashSecret = (): string => {
  const secret = process.env.OTP_HASH_SECRET;
  if (!secret && process.env.NODE_ENV === "production") {
    throw new Error("OTP_HASH_SECRET is required in production");
  }
  return secret ?? "";
};

// Hash the OTP before storing/comparing
const hashOtp = (otp: string): string => {
  return createHash("sha256")
    .update(otp + getOtpHashSecret())
    .digest("hex");
};

export const saveOtp = async (email: string, otp: string) => {
  const hashed = hashOtp(otp);
  await redis.set(`${OTP_PREFIX}${email}`, hashed, { ex: OTP_TTL_SECONDS });
  await redis.del(`${OTP_ATTEMPTS_PREFIX}${email}`);
};

// Atomically increments a counter within a fixed window; returns true when allowed.
export const consumeRateLimit = async (
  key: string,
  maxRequests: number,
  windowSeconds: number,
): Promise<boolean> => {
  const count = await redis.incr(key);
  if (count === 1) {
    await redis.expire(key, windowSeconds);
  }
  return count <= maxRequests;
};

// Compares a plaintext OTP against the stored hash using constant-time equality.
// Locks out (deletes) the OTP after MAX_OTP_ATTEMPTS failed attempts.
export const verifyOtp = async (email: string, otp: string): Promise<boolean> => {
  const storedHash = await redis.get<string>(`${OTP_PREFIX}${email}`);
  if (!storedHash) return false;

  const storedBuf = Buffer.from(storedHash, "hex");
  const incomingBuf = Buffer.from(hashOtp(otp), "hex");
  const isMatch =
    storedBuf.length === incomingBuf.length &&
    timingSafeEqual(storedBuf, incomingBuf);

  if (!isMatch) {
    const attemptsKey = `${OTP_ATTEMPTS_PREFIX}${email}`;
    const attempts = await redis.incr(attemptsKey);
    if (attempts === 1) {
      await redis.expire(attemptsKey, OTP_TTL_SECONDS);
    }
    if (attempts >= MAX_OTP_ATTEMPTS) {
      await deleteOtp(email);
    }
    return false;
  }

  return true;
};

export const deleteOtp = async (email: string) => {
  await redis.del(`${OTP_PREFIX}${email}`, `${OTP_ATTEMPTS_PREFIX}${email}`);
};