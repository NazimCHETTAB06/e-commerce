import { z } from "zod";

export const loginSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
});

export const registerSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
  firstName: z.string().min(2),
  lastName: z.string().min(2),
});

export const productSchema = z.object({
  name: z.string().min(3),
  description: z.string(),
  price: z.number().positive(),
  stock: z.number().int().min(0),
  minStock: z.number().int().min(0).optional(),
  maxStock: z.number().int().min(0).optional(),
  categoryId: z.string().cuid(),
  sku: z.string(),
  image: z.string().url(),
  images: z.array(z.string().url()).optional(),
});

export const createOrderSchema = z.object({
  items: z.array(
    z.object({
      productId: z.string().cuid(),
      quantity: z.number().int().positive(),
    })
  ),
  addressId: z.string().cuid(),
});


