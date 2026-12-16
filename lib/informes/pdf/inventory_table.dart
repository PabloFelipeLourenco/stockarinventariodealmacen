import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../modelos/product.dart';
import 'inventory_layout.dart';

const inventoryHeaders = [
  'Código', 'Producto', 'Categoría', 'Stock', 'Mín.', 'Precio', 'Valor'
];

// Versión inicial: tabla sin aplicar formato ni resaltar alertas.
// Se puede visualizar temporalmente usando esta función en InventoryReport.
pw.Table inventoryTableBase(List<Product> products) {
  return pw.TableHelper.fromTextArray(
    headers: inventoryHeaders,
    data: products.map((p) => [
      p.code, p.name, p.category, p.stock, p.minimumStock,
      p.unitPrice, p.valueCents / 100,
    ]).toList(),
    cellStyle: const pw.TextStyle(fontSize: 9),
  );
}

// Versión mejorada: usa la misma fuente de datos y una fila repetible.
pw.Table inventoryTable(List<Product> products) {
  pw.Widget cell(String value, int i, {bool header = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(5),
      child: pw.Align(
        alignment: i >= 3 ? pw.Alignment.centerRight : pw.Alignment.centerLeft,
        child: pw.Text(value, style: pw.TextStyle(fontSize: 9,
          color: header ? PdfColors.white : PdfColors.black,
          fontWeight: header ? pw.FontWeight.bold : pw.FontWeight.normal)),
      ),
    );
  }
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
    columnWidths: const {
      0: pw.FlexColumnWidth(0.8), 1: pw.FlexColumnWidth(2),
      2: pw.FlexColumnWidth(1.7), 3: pw.FlexColumnWidth(0.7),
      4: pw.FlexColumnWidth(0.7), 5: pw.FlexColumnWidth(1.1),
      6: pw.FlexColumnWidth(1.2),
    },
    children: [
      pw.TableRow(repeat: true,
        decoration: const pw.BoxDecoration(color: reportColor),
        children: List.generate(inventoryHeaders.length,
          (i) => cell(inventoryHeaders[i], i, header: true))),
      for (final p in products)
        pw.TableRow(
          decoration: pw.BoxDecoration(
            color: p.lowStock ? PdfColors.red100 : PdfColors.white),
          children: [
            cell(p.code, 0), cell(p.name, 1), cell(p.category, 2),
            cell('${p.stock}', 3), cell('${p.minimumStock}', 4),
            cell(money((p.unitPrice * 100).round()), 5), cell(money(p.valueCents), 6),
          ],
        ),
    ],
  );
}
