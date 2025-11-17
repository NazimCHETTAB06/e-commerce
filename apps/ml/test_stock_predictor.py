"""
Tests unitaires pour le module de prédiction de stock
"""

import unittest
from stock_predictor import StockPredictor


class TestStockPredictor(unittest.TestCase):
    """Tests pour la classe StockPredictor"""

    def setUp(self):
        """Configure les données de test"""
        self.sample_data = [
            {'quantity': 10, 'date': '2024-01-01'},
            {'quantity': 15, 'date': '2024-01-02'},
            {'quantity': 12, 'date': '2024-01-03'},
            {'quantity': 18, 'date': '2024-01-04'},
            {'quantity': 14, 'date': '2024-01-05'},
        ]

    def test_average_demand_calculation(self):
        """Teste le calcul de la demande moyenne"""
        predictor = StockPredictor(self.sample_data)
        avg = predictor.calculate_average_demand()
        self.assertAlmostEqual(avg, 13.8, places=1)

    def test_predict_demand(self):
        """Teste la prédiction de demande"""
        predictor = StockPredictor(self.sample_data, days_ahead=7)
        predicted = predictor.predict_demand()
        self.assertGreater(predicted, 0)
        self.assertIsInstance(predicted, int)

    def test_recommended_stock(self):
        """Teste le calcul du stock recommandé"""
        predictor = StockPredictor(self.sample_data)
        recommended = predictor.calculate_recommended_stock(50, 5)
        self.assertGreaterEqual(recommended, 5)

    def test_confidence_score(self):
        """Teste le calcul du score de confiance"""
        predictor = StockPredictor(self.sample_data)
        score = predictor.calculate_confidence_score()
        self.assertGreaterEqual(score, 0)
        self.assertLessEqual(score, 1)

    def test_prediction_empty_data(self):
        """Teste la prédiction avec données vides"""
        predictor = StockPredictor([])
        prediction = predictor.predict(50, 5)
        self.assertEqual(prediction['predictedDemand'], 0)

    def test_complete_prediction(self):
        """Teste une prédiction complète"""
        predictor = StockPredictor(self.sample_data)
        result = predictor.predict(100, 10)
        
        self.assertIn('predictedDemand', result)
        self.assertIn('recommendedStock', result)
        self.assertIn('confidenceScore', result)
        self.assertIn('forecastDate', result)
        self.assertIn('analysis', result)


if __name__ == '__main__':
    unittest.main()
