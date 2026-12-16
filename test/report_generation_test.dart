import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pdf/pdf.dart';
import 'package:stockar/informes/datos/inventario_datos.dart';
import 'package:stockar/informes/datos/sales_repository.dart';
import 'package:stockar/informes/modelos/sales_summary.dart';
import 'package:stockar/informes/pdf/inventory_report.dart';
import 'package:stockar/informes/pdf/report_template.dart';
import 'package:stockar/informes/pdf/sales_report.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => initializeDateFormatting('es_ES'));

  Future<void> checkPdf(ReportTemplate report) async {
    final bytes = await report.generate(PdfPageFormat.a4);
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  }

  test('Genera PDF de inventario completo, filtrado y vacío', () async {
    await checkPdf(InventoryReport(products, 'Todas', false));
    await checkPdf(InventoryReport(filterProducts('Todas', true), 'Todas', true));
    await checkPdf(InventoryReport(filterProducts('Tornillería', true),
        'Tornillería', true));
  });

  test('Lee el asset y genera PDF de ventas completo, de enero y vacío', () async {
    final sales = await const AssetSalesRepository().loadSales();
    expect(sales, isNotEmpty);
    await checkPdf(SalesReport(SalesSummary(sales), 'Todas las fechas'));
    final january = SalesSummary.filterDates(
        sales, DateTime(2027, 1, 1), DateTime(2027, 1, 31));
    await checkPdf(SalesReport(SalesSummary(january), 'Enero 2027'));
    await checkPdf(SalesReport(SalesSummary([]), 'Sin ventas'));
  });
}
