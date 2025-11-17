import { Router } from "express";
import { ProductController } from "@/controllers/product.controller";
import { authMiddleware, adminMiddleware } from "@/middleware/auth";
import { asyncHandler } from "@/middleware/errorHandler";

const router = Router();
const productController = new ProductController();

// Routes publiques
router.get("/", productController.getAllProducts);
router.get("/categories", productController.getCategories);
router.get("/search", productController.searchProducts);
router.get("/:id", productController.getProductById);
router.get("/slug/:slug", productController.getProductBySlug);

// Routes protégées (admin)
router.post(
  "/",
  asyncHandler(authMiddleware),
  asyncHandler(adminMiddleware),
  productController.createProduct
);

router.patch(
  "/:id",
  asyncHandler(authMiddleware),
  asyncHandler(adminMiddleware),
  productController.updateProduct
);

router.delete(
  "/:id",
  asyncHandler(authMiddleware),
  asyncHandler(adminMiddleware),
  productController.deleteProduct
);

export default router;


