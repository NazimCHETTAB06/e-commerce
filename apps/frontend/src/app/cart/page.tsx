'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { useCartStore } from '@/stores/cart';

interface CartItem {
  productId: string;
  name: string;
  price: number;
  quantity: number;
  image: string;
}

export default function CartPage() {
  const { items, removeItem, updateQuantity, clear, total } = useCartStore();
  const [mounted, setMounted] = useState(false);

  useEffect(() => {
    setMounted(true);
  }, []);

  if (!mounted) {
    return <div>Chargement...</div>;
  }

  if (items.length === 0) {
    return (
      <div className="container py-12">
        <div className="text-center">
          <h1 className="text-3xl font-bold mb-4">Votre panier est vide</h1>
          <p className="text-gray-600 mb-8">
            Découvrez nos produits et commencez vos achats!
          </p>
          <Link href="/products" className="btn-primary inline-block">
            Continuer vos achats
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="container py-12">
      <h1 className="text-3xl font-bold mb-8">Panier d'achat</h1>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* Items */}
        <div className="lg:col-span-2">
          <div className="space-y-4">
            {items.map((item: CartItem) => (
              <div key={item.productId} className="card p-6 flex gap-4">
                <img
                  src={item.image}
                  alt={item.name}
                  className="w-24 h-24 object-cover rounded"
                />

                <div className="flex-1">
                  <h3 className="font-semibold text-lg">{item.name}</h3>
                  <p className="text-gray-600 mb-2">
                    {item.price.toFixed(2)} € × {item.quantity}
                  </p>

                  <div className="flex gap-2 items-center">
                    <button
                      onClick={() =>
                        updateQuantity(item.productId, Math.max(1, item.quantity - 1))
                      }
                      className="btn-outline px-2 py-1"
                    >
                      −
                    </button>
                    <span className="w-8 text-center">{item.quantity}</span>
                    <button
                      onClick={() => updateQuantity(item.productId, item.quantity + 1)}
                      className="btn-outline px-2 py-1"
                    >
                      +
                    </button>
                  </div>
                </div>

                <div className="text-right">
                  <p className="font-bold text-lg mb-2">
                    {(item.price * item.quantity).toFixed(2)} €
                  </p>
                  <button
                    onClick={() => removeItem(item.productId)}
                    className="text-red-600 hover:text-red-800"
                  >
                    Supprimer
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* Résumé */}
        <div className="lg:col-span-1">
          <div className="card p-6 sticky top-20">
            <h2 className="text-xl font-bold mb-4">Résumé</h2>

            <div className="space-y-2 mb-6 border-b pb-4">
              <div className="flex justify-between">
                <span>Sous-total:</span>
                <span>{total().toFixed(2)} €</span>
              </div>
              <div className="flex justify-between">
                <span>Livraison:</span>
                <span>Gratuit</span>
              </div>
              <div className="flex justify-between text-gray-600">
                <span>Taxes:</span>
                <span>{(total() * 0.19).toFixed(2)} €</span>
              </div>
            </div>

            <div className="flex justify-between text-xl font-bold mb-6">
              <span>Total:</span>
              <span>{(total() * 1.19).toFixed(2)} €</span>
            </div>

            <button className="btn-primary w-full mb-2">
              Procéder au paiement
            </button>

            <button
              onClick={() => clear()}
              className="btn-outline w-full"
            >
              Vider le panier
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}


