import { Request, Response, NextFunction } from "express";
import { verifyToken } from "@/utils/jwt";
import { AuthenticationError, AuthorizationError } from "@/utils/errors";
import { AuthPayload } from "@/types/auth";

declare global {
  namespace Express {
    interface Request {
      user?: AuthPayload;
    }
  }
}

export const authMiddleware = (
  req: Request,
  res: Response,
  next: NextFunction
) => {
  const token = req.headers.authorization?.replace("Bearer ", "");

  if (!token) {
    throw new AuthenticationError();
  }

  const payload = verifyToken(token);
  req.user = payload;
  next();
};

export const adminMiddleware = (
  req: Request,
  res: Response,
  next: NextFunction
) => {
  if (!req.user || req.user.role !== "ADMIN") {
    throw new AuthorizationError();
  }
  next();
};


