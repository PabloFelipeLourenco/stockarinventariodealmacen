import '../modelos/product.dart';

// Nombres y stock inicial de StockAR; precios de ejemplo para la práctica.
const products = [
  Product('P01', 'Tornillo M6', 'Tornillería', 100, 0.15, 50),
  Product('P02', 'Tornillo M8', 'Tornillería', 100, 0.20, 50),
  Product('P03', 'Tuerca M6', 'Tornillería', 100, 0.10, 40),
  Product('P04', 'Arandela M6', 'Tornillería', 100, 0.05, 40),
  Product('P05', 'Cable 1.5mm', 'Electricidad', 100, 0.80, 20),
  Product('P06', 'Interruptor', 'Electricidad', 5, 3.50, 10),
  Product('P07', 'Enchufe', 'Electricidad', 100, 4.25, 10),
  Product('P08', 'Destornillador', 'Herramientas', 3, 6.90, 5),
  Product('P09', 'Martillo', 'Herramientas', 100, 12.50, 5),
  Product('P10', 'Alicates', 'Herramientas', 100, 9.75, 5),
];

List<Product> filterProducts(String category, bool lowOnly) {
  return products.where((p) {
    return (category == 'Todas' || p.category == category) &&
        (!lowOnly || p.lowStock);
  }).toList();
}
