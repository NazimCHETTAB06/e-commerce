import { Request, Response } from "express";
import { ProductService } from "@/services/product.service";
import { asyncHandler } from "@/middleware/errorHandler";
import { productSchema } from "@/schemas/validation";

const productService = new ProductService();

export class ProductController {
  getAllProducts = asyncHandler(async (req: Request, res: Response) => {
    const page = parseInt(req.query.page as string) || 1;
    const limit = parseInt(req.query.limit as string) || 10;
    const categoryId = req.query.categoryId as string;
    const search = req.query.search as string;

    const result = await productService.getAllProducts(page, limit, categoryId, search);

    res.json({
      success: true,
      data: result,
    });
  });

  getProductById = asyncHandler(async (req: Request, res: Response) => {
    const { id } = req.params;
    const product = await productService.getProductById(id);

    res.json({
      success: true,
      data: product,
    });
  });

  getProductBySlug = asyncHandler(async (req: Request, res: Response) => {
    const { slug } = req.params;
    const product = await productService.getProductBySlug(slug);

    res.json({
      success: true,
      data: product,
    });
  });

  createProduct = asyncHandler(async (req: Request, res: Response) => {
    const data = productSchema.parse(req.body);
    const product = await productService.createProduct(data);

    res.status(201).json({
      success: true,
      data: product,
    });
  });

  updateProduct = asyncHandler(async (req: Request, res: Response) => {
    const { id } = req.params;
    const data = productSchema.partial().parse(req.body);
    const product = await productService.updateProduct(id, data);

    res.json({
      success: true,
      data: product,
    });
  });

  deleteProduct = asyncHandler(async (req: Request, res: Response) => {
    const { id } = req.params;
    await productService.deleteProduct(id);

    res.json({
      success: true,
      message: "Product deleted successfully",
    });
  });

  getCategories = asyncHandler(async (req: Request, res: Response) => {
    const categories = await productService.getCategories();

    res.json({
      success: true,
      data: categories,
    });
  });

  searchProducts = asyncHandler(async (req: Request, res: Response) => {
    const { q, categoryId } = req.query;
    
    if (!q) {
      return res.status(400).json({
        success: false,
        message: "Search query is required",
      });
    }

    const products = await productService.searchProducts(q as string, {
      categoryId: categoryId as string,
    });

    res.json({
      success: true,
      data: products,
    });
  });
}


