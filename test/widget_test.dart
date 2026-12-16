import 'package:flutter_test/flutter_test.dart';
import 'package:stockar/informes/datos/inventario_datos.dart';

void main() {
  test('El inventario tiene 10 productos y 3 categorías', () {
    expect(products.length, 10);
    expect(products.map((p) => p.category).toSet().length, 3);
  });

  test('Los filtros se combinan y pueden no devolver resultados', () {
    expect(filterProducts('Todas', true).length, 2);
    expect(filterProducts('Electricidad', true).single.name, 'Interruptor');
    expect(filterProducts('Tornillería', true), isEmpty);
  });
}
