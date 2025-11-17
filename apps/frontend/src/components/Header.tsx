'use client';

import Link from 'next/link';
import { useState } from 'react';

export default function Header() {
  const [isMenuOpen, setIsMenuOpen] = useState(false);

  return (
    <header className="bg-white shadow-sm sticky top-0 z-50">
      <nav className="container py-4 flex justify-between items-center">
        <Link href="/" className="text-2xl font-bold text-blue-600">
          EShop
        </Link>

        <div className="hidden md:flex gap-8">
          <Link href="/products" className="hover:text-blue-600">
            Produits
          </Link>
          <Link href="/categories" className="hover:text-blue-600">
            Catégories
          </Link>
          <Link href="/about" className="hover:text-blue-600">
            À propos
          </Link>
        </div>

        <div className="flex gap-4">
          <Link href="/cart" className="btn-outline">
            Panier
          </Link>
          <Link href="/auth/login" className="btn-primary">
            Connexion
          </Link>
        </div>

        <button
          className="md:hidden"
          onClick={() => setIsMenuOpen(!isMenuOpen)}
        >
          ☰
        </button>
      </nav>

      {isMenuOpen && (
        <div className="md:hidden border-t">
          <div className="container py-4 flex flex-col gap-4">
            <Link href="/products">Produits</Link>
            <Link href="/categories">Catégories</Link>
            <Link href="/about">À propos</Link>
          </div>
        </div>
      )}
    </header>
  );
}


