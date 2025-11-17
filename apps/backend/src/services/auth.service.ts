import { generateToken } from "@/utils/jwt";
import { AuthPayload } from "@/types/auth";
import { UserRepository } from "@/repositories/user.repository";

const userRepository = new UserRepository();

export class AuthService {
  async login(email: string, password: string) {
    const user = await userRepository.verifyPassword(email, password);
    const token = generateToken(user as AuthPayload);

    return {
      user,
      token,
    };
  }

  async register(email: string, password: string, firstName: string, lastName: string) {
    const user = await userRepository.create(email, password, firstName, lastName);
    const token = generateToken(user as AuthPayload);

    return {
      user,
      token,
    };
  }

  async getProfile(userId: string) {
    return userRepository.findById(userId);
  }
}


