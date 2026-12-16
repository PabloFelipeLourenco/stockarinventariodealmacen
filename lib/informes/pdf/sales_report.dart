import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../modelos/sales_summary.dart';
import 'report_template.dart';
import 'sales_chart.dart';

class SalesReport extends ReportTemplate {
  final SalesSummary summary;
  final String period;
  final bool sampleData;

  SalesReport(this.summary, this.period, {this.sampleData = true});

  @override
  String get title => 'Informe de ventas';

  @override
  String get subtitle => 'Periodo: $period';

  @override
  List<pw.Widget> buildContent() {
    final groups = summary.groups;
    return [
      if (sampleData)
        pw.Text('Fuente: ventas.json de ejemplo (datos simulados).',
            style: const pw.TextStyle(fontSize: 9)),
      pw.SizedBox(height: 8),
      if (groups.isEmpty)
        pw.Text('No hay ventas en el periodo seleccionado.')
      else ...[
        pw.Text('Importe por categoría (sin IVA)',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
        for (var i = 0; i < groups.length; i += 5)
          salesChart(groups.skip(i).take(5).toList(), groups.first.amountCents),
        pw.SizedBox(height: 12),
        for (final group in groups) ...[
          pw.NewPage(freeSpace: 100),
          pw.Container(
            color: reportColor,
            padding: const pw.EdgeInsets.all(6),
            child: pw.Text(group.category, style: pw.TextStyle(
              color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
          ),
          pw.TableHelper.fromTextArray(
            headers: ['Fecha', 'Cliente', 'Producto', 'Uds.', 'Precio', 'Importe'],
            data: group.sales.map((s) => [
              day(s.date), s.customer, s.product, s.units,
              money(s.unitPriceCents), money(s.amountCents),
            ]).toList(),
            headerCount: 1,
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellAlignments: const {
              3: pw.Alignment.centerRight,
              4: pw.Alignment.centerRight,
              5: pw.Alignment.centerRight,
            },
            columnWidths: const {
              0: pw.FlexColumnWidth(1.2), 1: pw.FlexColumnWidth(1.3),
              2: pw.FlexColumnWidth(1.8), 3: pw.FlexColumnWidth(0.6),
              4: pw.FlexColumnWidth(1), 5: pw.FlexColumnWidth(1.2),
            },
            border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
          ),
          pw.Container(
            padding: const pw.EdgeInsets.all(6),
            decoration: const pw.BoxDecoration(color: PdfColors.grey100),
            child: pw.Text('Subtotal: ${group.lines} líneas | '
              '${group.units} unidades | ${money(group.amountCents)}',
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
          ),
          pw.SizedBox(height: 12),
        ],
      ],
      summaryBox({
        'Categorías': '${groups.length}',
        'Líneas de venta': '${summary.lines}',
        'Unidades': '${summary.units}',
        'Base imponible': money(summary.baseCents),
        'IVA (21 %)': money(summary.vatCents),
        'Total con IVA': money(summary.totalCents),
      }),
    ];
  }
}
