import e, {
  Router,
  type NextFunction,
  type Request,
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
  },
  signupController,
);

export default authRouter;
