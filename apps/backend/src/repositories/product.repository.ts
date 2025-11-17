import { PrismaClient } from "@prisma/client";
import { NotFoundError } from "@/utils/errors";

const prisma = new PrismaClient();

export class ProductRepository {
  async findAll(
    skip: number = 0,
    take: number = 10,
    categoryId?: string,
    search?: string
  ) {
    const where: any = { isActive: true };

    if (categoryId) {
      where.categoryId = categoryId;
    }

    if (search) {
      where.OR = [
        { name: { contains: search, mode: "insensitive" } },
        { description: { contains: search, mode: "insensitive" } },
      ];
    }

    const [products, total] = await Promise.all([
      prisma.product.findMany({
        where,
        skip,
        take,
        include: { category: true },
      }),
      prisma.product.count({ where }),
    ]);

    return { products, total, pages: Math.ceil(total / take) };
  }

  async findById(id: string) {
    const product = await prisma.product.findUnique({
      where: { id },
      include: {
        category: true,
        inventory: true,
        reviews: {
          include: { user: { select: { firstName: true, lastName: true } } },
        },
      },
    });

    if (!product) {
      throw new NotFoundError("Product");
    }

    return product;
  }

  async findBySlug(slug: string) {
    return prisma.product.findUnique({
      where: { slug },
      include: { category: true, reviews: true },
    });
  }

  async create(data: any) {
    return prisma.product.create({
      data: {
        ...data,
        inventory: {
          create: {
            quantity: data.stock,
          },
        },
      },
      include: { category: true, inventory: true },
    });
  }

  async update(id: string, data: any) {
    const product = await this.findById(id);

    return prisma.product.update({
      where: { id },
      data: {
        ...data,
        ...(data.stock && {
          inventory: {
            update: {
              where: { productId: id },
              data: { quantity: data.stock },
            },
          },
        }),
      },
      include: { category: true, inventory: true },
    });
  }

  async delete(id: string) {
    await this.findById(id);
    return prisma.product.delete({
      where: { id },
    });
  }
}


