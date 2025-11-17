import { Request, Response } from "express";
import { AuthService } from "@/services/auth.service";
import { loginSchema, registerSchema } from "@/schemas/validation";
import { asyncHandler } from "@/middleware/errorHandler";

const authService = new AuthService();

export class AuthController {
  login = asyncHandler(async (req: Request, res: Response) => {
    const { email, password } = loginSchema.parse(req.body);
    const result = await authService.login(email, password);

    res.json({
      success: true,
      data: result,
    });
  });

  register = asyncHandler(async (req: Request, res: Response) => {
    const { email, password, firstName, lastName } = registerSchema.parse(req.body);
    const result = await authService.register(email, password, firstName, lastName);

    res.status(201).json({
      success: true,
      data: result,
    });
  });

  getProfile = asyncHandler(async (req: Request, res: Response) => {
    const userId = req.user?.id;
    if (!userId) {
      return res.status(401).json({ success: false, message: "Unauthorized" });
    }

    const profile = await authService.getProfile(userId);

    res.json({
      success: true,
      data: profile,
    });
  });
}


