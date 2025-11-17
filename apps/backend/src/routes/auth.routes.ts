import { Router } from "express";
import { AuthController } from "@/controllers/auth.controller";
import { authMiddleware } from "@/middleware/auth";
import { asyncHandler } from "@/middleware/errorHandler";

const router = Router();
const authController = new AuthController();

router.post("/login", authController.login);
router.post("/register", authController.register);
router.get("/profile", asyncHandler(authMiddleware), authController.getProfile);

export default router;


