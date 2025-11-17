'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';

interface Product {
  id: string;
  name: string;
  slug: string;
  price: number;
  image: string;
  stock: number;
}

export default function ProductsPage() {
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchProducts();
  }, []);

  const fetchProducts = async () => {
    try {
      const response = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/api/products`);
      const data = await response.json();
      setProducts(data.data?.products || []);
    } catch (error) {
      console.error('Erreur lors de la récupération des produits:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return <div className="container py-12">Chargement...</div>;
  }

  return (
    <div className="container py-12">
      <h1 className="text-3xl font-bold mb-8">Nos produits</h1>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        {products.map((product) => (
          <Link
            key={product.id}
            href={`/products/${product.slug}`}
            className="card p-6 hover:shadow-lg transition-shadow"
          >
            <img
              src={product.image}
              alt={product.name}
              className="w-full h-48 object-cover rounded-lg mb-4"
            />

            <h3 className="font-semibold text-lg mb-2">{product.name}</h3>

            <div className="flex justify-between items-center">
              <p className="text-2xl font-bold text-blue-600">
                {product.price.toFixed(2)} €
              </p>
              <p className="text-sm text-gray-600">
                {product.stock > 0 ? `${product.stock} en stock` : 'Rupture'}
              </p>
            </div>
          </Link>
        ))}
      </div>
    </div>
  );
}


