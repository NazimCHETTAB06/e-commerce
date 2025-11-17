import { PrismaClient } from "@prisma/client";
import bcrypt from "bcryptjs";

const prisma = new PrismaClient();

async function main() {
  console.log("🌱 Seeding database...");

  // Nettoyer la base de données
  await prisma.review.deleteMany();
  await prisma.orderItem.deleteMany();
  await prisma.order.deleteMany();
  await prisma.address.deleteMany();
  await prisma.inventory.deleteMany();
  await prisma.product.deleteMany();
  await prisma.category.deleteMany();
  await prisma.user.deleteMany();

  // Créer les utilisateurs
  const adminPassword = await bcrypt.hash("admin123", 10);
  const userPassword = await bcrypt.hash("user123", 10);

  const admin = await prisma.user.create({
    data: {
      email: "admin@ecommerce.com",
      password: adminPassword,
      firstName: "Admin",
      lastName: "User",
      role: "ADMIN",
    },
  });

  const user1 = await prisma.user.create({
    data: {
      email: "client@ecommerce.com",
      password: userPassword,
      firstName: "Jean",
      lastName: "Dupont",
      role: "CLIENT",
    },
  });

  // Adresses
  await prisma.address.create({
    data: {
      street: "123 Rue de Paris",
      city: "Alger",
      state: "Alger",
      zipCode: "16000",
      country: "Algérie",
      isDefault: true,
      userId: user1.id,
    },
  });

  // Catégories
  const electronicsCategory = await prisma.category.create({
    data: {
      name: "Électronique",
      slug: "electronique",
      description: "Produits électroniques et informatique",
    },
  });

  const fashionCategory = await prisma.category.create({
    data: {
      name: "Mode",
      slug: "mode",
      description: "Vêtements et accessoires",
    },
  });

  // Produits Électronique
  const product1 = await prisma.product.create({
    data: {
      name: "Laptop Pro 15",
      slug: "laptop-pro-15",
      description:
        "Laptop professionnel haute performance avec processeur dernière génération",
      price: 1299.99,
      image: "https://via.placeholder.com/500?text=Laptop+Pro",
      images: [
        "https://via.placeholder.com/500?text=Laptop+Pro+1",
        "https://via.placeholder.com/500?text=Laptop+Pro+2",
      ],
      stock: 15,
      minStock: 5,
      maxStock: 100,
      sku: "LAP-PRO-15-001",
      categoryId: electronicsCategory.id,
    },
  });

  const product2 = await prisma.product.create({
    data: {
      name: "Smartphone Ultra X",
      slug: "smartphone-ultra-x",
      description: "Smartphone dernier cri avec caméra 108MP",
      price: 899.99,
      image: "https://via.placeholder.com/500?text=Smartphone",
      images: [],
      stock: 25,
      minStock: 10,
      maxStock: 200,
      sku: "PHONE-ULTRA-X-001",
      categoryId: electronicsCategory.id,
    },
  });

  const product3 = await prisma.product.create({
    data: {
      name: "Casque Wireless Pro",
      slug: "casque-wireless-pro",
      description: "Casque audio sans fil avec réduction de bruit active",
      price: 349.99,
      image: "https://via.placeholder.com/500?text=Casque",
      images: [],
      stock: 40,
      minStock: 5,
      maxStock: 150,
      sku: "HEADSET-WL-PRO-001",
      categoryId: electronicsCategory.id,
    },
  });

  // Produits Mode
  const product4 = await prisma.product.create({
    data: {
      name: "T-Shirt Premium",
      slug: "tshirt-premium",
      description: "T-shirt 100% coton premium avec design exclusif",
      price: 49.99,
      image: "https://via.placeholder.com/500?text=T-Shirt",
      images: [],
      stock: 100,
      minStock: 20,
      maxStock: 500,
      sku: "TSHIRT-PREM-001",
      categoryId: fashionCategory.id,
    },
  });

  // Inventaires
  await prisma.inventory.create({
    data: {
      productId: product1.id,
      quantity: 15,
      warehouseLocation: "A1-001",
    },
  });

  await prisma.inventory.create({
    data: {
      productId: product2.id,
      quantity: 25,
      warehouseLocation: "B2-001",
    },
  });

  await prisma.inventory.create({
    data: {
      productId: product3.id,
      quantity: 40,
      warehouseLocation: "C3-001",
    },
  });

  await prisma.inventory.create({
    data: {
      productId: product4.id,
      quantity: 100,
      warehouseLocation: "D4-001",
    },
  });

  console.log("✅ Database seeded successfully!");
}

main()
  .catch((e) => {
    console.error(e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });


