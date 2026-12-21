import type { Response } from "express";

import { Prisma } from "../../../generated/prisma/client.js";

import { prisma } from "../../../lib/prisma.js";
import { generateTokens } from "../../../services/tokens.service.js";
import { deleteOtp } from "../../../services/redis.service.js";
import { generateUniqueCode } from "../../../utils/generateUUID.js";
import { type SignupRequest } from "../auth.validator.js";

export const signupController = async (req: SignupRequest, res: Response) => {
  try {
    // 1. Validated data
    const { email, displayName, username, avatarUrl } = req.parsedData!;

    // 2. Check if user already exists using email
    const existingUser = await prisma.user.findUnique({ where: { email } });
    if (existingUser) {
      return res.status(409).json({ success: false, message: "user already exists" });
    }

    // 3. Check if same username exists
    const usernameTaken = await prisma.profile.findUnique({ where: { username } });
    if (usernameTaken) {
      return res.status(409).json({ success: false, message: "username already taken" });
    }

    // 4. Generate an 8-digit unique id for the user
    const userId = await generateUniqueCode();

    // 5. Create user with email and create user profile — simultaneously
    const { user, profile } = await prisma.$transaction(async (tx) => {
      const user = await tx.user.create({
        data: { userId, email, isVerified: true },
      });

      const profile = await tx.profile.create({
        data: {
          userId: user.userId,
          username,
          displayName,
          avatarUrl: avatarUrl ?? null,
        },
      });

      return { user, profile };
    });

    // Consume the OTP only after the account transaction has committed.
    // If validation or account creation fails, the OTP remains usable until TTL expiry.
    await deleteOtp(email);

    // 6. Generate tokens
    const { accessToken, refreshToken } = generateTokens({ userId: user.userId, email: user.email });

    // 7. Respond — cookies (httpOnly) for web, tokens in body for mobile.
    // Web never gets raw tokens in the response body: if an XSS bug ever
    // let injected JS read localStorage, httpOnly cookies stay out of reach
    // (document.cookie can't see httpOnly cookies either). Mobile has no
    // cookie jar, so it needs the tokens directly to persist in secure
    // storage (Keychain / Keystore).
    const clientType = req.headers["x-client-type"];

    if (clientType === "web") {
      res.cookie("accessToken", accessToken, {
        httpOnly: true,
        secure: true,
        sameSite: "strict",
      });
      res.cookie("refreshToken", refreshToken, {
        httpOnly: true,
        secure: true,
        sameSite: "strict",
      });

      return res.status(201).json({
        success: true,
        profile,
      });
    }

    // Mobile (or unspecified client type — treat as mobile/non-browser default)
    return res.status(201).json({
      success: true,
      profile,
      accessToken,
      refreshToken,
    });
  } catch (err) {
    if (
      err instanceof Prisma.PrismaClientKnownRequestError &&
      err.code === "P2002"
    ) {
      return res
        .status(409)
        .json({ success: false, message: "email or username already exists" });
    }
    console.error("signupController error:", err);
    return res.status(500).json({ success: false, message: "Something went wrong while creating your account" });
  }
};
