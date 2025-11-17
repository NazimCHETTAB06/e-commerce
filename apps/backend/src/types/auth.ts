export interface AuthPayload {
  id: string;
  email: string;
  role: "CLIENT" | "ADMIN";
}

export interface TokenPayload extends AuthPayload {
  iat: number;
  exp: number;
}


