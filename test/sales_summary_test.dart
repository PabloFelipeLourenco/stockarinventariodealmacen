import 'package:flutter_test/flutter_test.dart';
import 'package:stockar/informes/modelos/sale.dart';
import 'package:stockar/informes/modelos/sales_summary.dart';

void main() {
  final sales = [
    Sale(DateTime(2027, 1, 1), 'A', 'Tornillo', 'Tornillería', 2, 100),
    Sale(DateTime(2027, 1, 31, 18, 30), 'B', 'Martillo', 'Herramientas', 3, 1000),
    Sale(DateTime(2027, 2, 1), 'C', 'Alicates', 'Herramientas', 1, 500),
  ];

  test('Agrupación y orden descendente por importe', () {
    final groups = SalesSummary(sales).groups;
    expect(groups.map((g) => g.category).toList(),
        ['Herramientas', 'Tornillería']);
    expect(groups.first.lines, 2);
    expect(groups.first.units, 4);
    expect(groups.first.amountCents, 3500);
  });

  test('Base, IVA y total con céntimos exactos', () {
    final summary = SalesSummary(sales);
    expect(summary.lines, 3);
    expect(summary.units, 6);
    expect(summary.baseCents, 3700);
    expect(summary.vatCents, 777);
    expect(summary.totalCents, 4477);
  });

  test('El último día a las 18:30 entra, el día siguiente no', () {
    final filtered = SalesSummary.filterDates(
        sales, DateTime(2027, 1, 1), DateTime(2027, 1, 31));
    expect(filtered, [sales[0], sales[1]]);
  });

  test('Lee números de JSON y calcula el importe', () {
    final sale = Sale.fromJson({
      'fecha': '2027-01-31T18:30:00',
      'cliente': 'A',
      'producto': 'Cable',
      'categoria': 'Electricidad',
      'unidades': '2',
      'precioUnitario': 0.8,
    });
    expect(sale.amountCents, 160);
    expect(sale.date.hour, 18);
  });

  test('Rechaza una venta que no tiene los campos requeridos', () {
    expect(() => Sale.fromJson({'fecha': 'no válida'}), throwsFormatException);
  });
}
