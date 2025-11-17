'use client';

export default function Footer() {
  return (
    <footer className="bg-gray-900 text-white py-12">
      <div className="container">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          <div>
            <h3 className="text-xl font-bold mb-4">À propos</h3>
            <p className="text-gray-400">
              Plateforme e-commerce de CHETTAB Nazim pour le portfolio.
            </p>
          </div>

          <div>
            <h3 className="text-xl font-bold mb-4">Liens rapides</h3>
            <ul className="text-gray-400 space-y-2">
              <li><a href="#" className="hover:text-white">Accueil</a></li>
              <li><a href="#" className="hover:text-white">Produits</a></li>
              <li><a href="#" className="hover:text-white">Contact</a></li>
            </ul>
          </div>

          <div>
            <h3 className="text-xl font-bold mb-4">Support</h3>
            <ul className="text-gray-400 space-y-2">
              <li><a href="#" className="hover:text-white">FAQ</a></li>
              <li><a href="#" className="hover:text-white">Livraison</a></li>
              <li><a href="#" className="hover:text-white">Retours</a></li>
            </ul>
          </div>

          <div>
            <h3 className="text-xl font-bold mb-4">Nous contacter</h3>
            <p className="text-gray-400">Email: info@ecommerce.com</p>
            <p className="text-gray-400">Tel: +213 XXX XXX XXX</p>
          </div>
        </div>

        <div className="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400">
          <p>&copy; 2024 E-Commerce Platform. Tous droits réservés.</p>
        </div>
      </div>
    </footer>
  );
}


