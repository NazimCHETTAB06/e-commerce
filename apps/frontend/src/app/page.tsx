'use client';

export default function Home() {
  return (
    <div>
      {/* Hero Section */}
      <section className="bg-gradient-to-r from-blue-600 to-blue-800 text-white py-20">
        <div className="container">
          <h1 className="text-5xl font-bold mb-4">Bienvenue sur notre E-Commerce</h1>
          <p className="text-xl mb-8 max-w-2xl">
            Découvrez notre sélection exclusive de produits de qualité avec les meilleures prix du marché.
          </p>
          <a href="/products" className="btn-primary inline-block">
            Commencer vos achats
          </a>
        </div>
      </section>

      {/* Featured Products Section */}
      <section className="py-16">
        <div className="container">
          <h2 className="text-3xl font-bold mb-8">Produits populaires</h2>
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            {/* Les produits seront affichés ici avec un composant */}
            <div className="card p-6">
              <div className="bg-gray-200 h-48 rounded-lg mb-4"></div>
              <h3 className="font-semibold text-lg">Produit</h3>
              <p className="text-gray-600 mb-4">Description du produit</p>
              <p className="text-2xl font-bold text-blue-600 mb-4">99,99 €</p>
              <button className="btn-primary w-full">Ajouter au panier</button>
            </div>
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="bg-blue-50 py-16">
        <div className="container text-center">
          <h2 className="text-3xl font-bold mb-4">Rejoignez nos clients satisfaits</h2>
          <p className="text-xl text-gray-600 mb-8">
            Plus de 10,000 clients nous font confiance pour leurs achats en ligne.
          </p>
        </div>
      </section>
    </div>
  );
}


