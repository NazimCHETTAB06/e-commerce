"""
Module de prédiction de stock utilisant une analyse simple de la demande
"""

import json
import sys
from datetime import datetime, timedelta
from typing import List, Dict, Any


class StockPredictor:
    """Classe pour prédire les niveaux de stock basés sur l'historique des ventes"""

    def __init__(self, historical_data: List[Dict[str, Any]], days_ahead: int = 7):
        """
        Initialise le prédicteur
        
        Args:
            historical_data: Liste des données historiques de vente
            days_ahead: Nombre de jours à prédire
        """
        self.historical_data = historical_data
        self.days_ahead = days_ahead

    def calculate_average_demand(self) -> float:
        """Calcule la demande moyenne"""
        if not self.historical_data:
            return 0
        
        total = sum(item.get('quantity', 0) for item in self.historical_data)
        return total / len(self.historical_data)

    def predict_demand(self) -> int:
        """Prédit la demande future"""
        avg_demand = self.calculate_average_demand()
        # Prédiction simple : moyenne * nombre de jours
        predicted = avg_demand * self.days_ahead
        return int(predicted)

    def calculate_recommended_stock(self, current_stock: int, min_stock: int) -> int:
        """
        Calcule le stock recommandé
        
        Args:
            current_stock: Stock actuel
            min_stock: Stock minimum requis
            
        Returns:
            Niveau de stock recommandé
        """
        predicted_demand = self.predict_demand()
        safety_stock = int(predicted_demand * 0.1)  # 10% de marge de sécurité
        recommended = predicted_demand + safety_stock

        if recommended < min_stock:
            recommended = min_stock

        return recommended

    def calculate_confidence_score(self) -> float:
        """Calcule le score de confiance de la prédiction"""
        if len(self.historical_data) < 3:
            return 0.5
        
        # Score basé sur la quantité de données disponibles
        confidence = min(len(self.historical_data) / 30, 1.0)
        return confidence

    def predict(self, current_stock: int, min_stock: int) -> Dict[str, Any]:
        """
        Effectue une prédiction complète
        
        Args:
            current_stock: Stock actuel
            min_stock: Stock minimum requis
            
        Returns:
            Dictionnaire contenant les prédictions
        """
        predicted_demand = self.predict_demand()
        recommended_stock = self.calculate_recommended_stock(current_stock, min_stock)
        confidence_score = self.calculate_confidence_score()

        return {
            'predictedDemand': predicted_demand,
            'recommendedStock': recommended_stock,
            'confidenceScore': round(confidence_score, 2),
            'forecastDate': (datetime.now() + timedelta(days=self.days_ahead)).isoformat(),
            'analysis': {
                'current_stock': current_stock,
                'min_stock': min_stock,
                'average_daily_demand': round(self.calculate_average_demand(), 2),
                'prediction_days': self.days_ahead,
                'needs_restock': current_stock < recommended_stock,
                'restock_quantity': max(0, recommended_stock - current_stock)
            }
        }


def main():
    """Point d'entrée principal"""
    if len(sys.argv) < 2:
        print(json.dumps({'error': 'Missing arguments'}))
        sys.exit(1)

    try:
        # Récupère les données en argument
        data = json.loads(sys.argv[1])
        
        historical_data = data.get('historicalData', [])
        current_stock = data.get('currentStock', 0)
        min_stock = data.get('minStock', 5)
        days_ahead = data.get('daysAhead', 7)

        predictor = StockPredictor(historical_data, days_ahead)
        prediction = predictor.predict(current_stock, min_stock)

        print(json.dumps(prediction))
        
    except Exception as e:
        print(json.dumps({'error': str(e)}))
        sys.exit(1)


if __name__ == '__main__':
    main()
