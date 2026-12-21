import {
  Router,
  type NextFunction,

  type Response,
} from "express";
import {
  sendOtpController,
  verifyOtpController,
} from "../features/Auth/signin/signin.controller.js";
import { signupController } from "../features/Auth/signup/signup.controller.js";
import { verifyOtp } from "../services/redis.service.js";
import {
  signupValidator,
  type SignupRequest,
} from "../features/Auth/auth.validator.js";

const authRouter = Router();

authRouter.post("/send-otp", sendOtpController);
authRouter.post("/verify-otp", verifyOtpController);

authRouter.post(
  "/signup",
  signupValidator,
  async (req: SignupRequest, res: Response, next: NextFunction) => {
    try {
      const isOtpValid = await verifyOtp(
        req.parsedData!.email,
        req.parsedData!.otp,
      );
      if (!isOtpValid) {
        return res.status(400).json({
          success: false,
          message: "Invalid or expired OTP",
        });
      }
      next();
    } catch (err) {
      console.error("signup OTP middleware error:", err);
      return res.status(500).json({
        success: false,
        message: "Something went wrong while verifying OTP",
      });
    }
  },
  signupController,
);

export default authRouter;
