'use client';

export default function AdminPage() {
  return (
    <div className="container py-12">
      <h1 className="text-4xl font-bold mb-8">Dashboard Administrateur</h1>

      <div className="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
        <div className="card p-6">
          <h3 className="text-gray-600 font-medium mb-2">Ventes totales</h3>
          <p className="text-3xl font-bold">12,500 €</p>
        </div>

        <div className="card p-6">
          <h3 className="text-gray-600 font-medium mb-2">Commandes</h3>
          <p className="text-3xl font-bold">42</p>
        </div>

        <div className="card p-6">
          <h3 className="text-gray-600 font-medium mb-2">Produits</h3>
          <p className="text-3xl font-bold">128</p>
        </div>

        <div className="card p-6">
          <h3 className="text-gray-600 font-medium mb-2">Utilisateurs</h3>
          <p className="text-3xl font-bold">256</p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        <div className="card p-6">
          <h2 className="text-xl font-bold mb-4">Gestion des produits</h2>
          <p className="text-gray-600 mb-4">À venir...</p>
        </div>

        <div className="card p-6">
          <h2 className="text-xl font-bold mb-4">Alertes de stock</h2>
          <p className="text-gray-600 mb-4">À venir...</p>
        </div>
      </div>
    </div>
  );
}


