import { ProductRepository } from "@/repositories/product.repository";
import { PrismaClient } from "@prisma/client";

const productRepository = new ProductRepository();
const prisma = new PrismaClient();

export class ProductService {
  async getAllProducts(
    page: number = 1,
    limit: number = 10,
    categoryId?: string,
    search?: string
  ) {
    const skip = (page - 1) * limit;
    return productRepository.findAll(skip, limit, categoryId, search);
  }

  async getProductById(id: string) {
    return productRepository.findById(id);
  }

  async getProductBySlug(slug: string) {
    return productRepository.findBySlug(slug);
  }

  async createProduct(data: any) {
    return productRepository.create(data);
  }

  async updateProduct(id: string, data: any) {
    return productRepository.update(id, data);
  }

  async deleteProduct(id: string) {
    return productRepository.delete(id);
  }

  async getCategories() {
    return prisma.category.findMany({
      include: {
        _count: {
          select: { products: true },
        },
      },
    });
  }

  async searchProducts(query: string, filters?: { categoryId?: string }) {
    const where: any = {
      isActive: true,
      OR: [
        { name: { contains: query, mode: "insensitive" } },
        { description: { contains: query, mode: "insensitive" } },
        { sku: { contains: query, mode: "insensitive" } },
      ],
    };

    if (filters?.categoryId) {
      where.categoryId = filters.categoryId;
    }

    return prisma.product.findMany({
      where,
      include: { category: true },
      take: 50,
    });
  }
}


