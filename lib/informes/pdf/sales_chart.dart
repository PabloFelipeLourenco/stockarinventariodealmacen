import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../modelos/sales_summary.dart';
import 'report_template.dart';

pw.Widget salesChart(List<SaleGroup> groups, int maxAmountCents) {
  final maxEuros = maxAmountCents / 100;
  // Escala 1, 2, 5, 10, 20, 50... hasta cubrir el mayor importe.
  var step = 1;
  while (step * 4 < maxEuros) {
    var factor = 1;
    while (step >= factor * 10) {
      factor *= 10;
    }
    step = step == factor ? 2 * factor :
        step == 2 * factor ? 5 * factor : 10 * factor;
  }
  final xValues = List<int>.generate(groups.length + 2, (i) => i);

  return pw.SizedBox(
    height: 190,
    child: pw.Chart(
      grid: pw.CartesianGrid(
        xAxis: pw.FixedAxis(xValues, format: (n) {
          final i = n.toInt() - 1;
          return i < 0 || i >= groups.length ? '' : groups[i].category;
        }, textStyle: const pw.TextStyle(fontSize: 8)),
        yAxis: pw.FixedAxis(
          List<int>.generate(5, (i) => i * step),
          format: (n) => '${NumberFormat.decimalPattern("es_ES").format(n)} €',
          divisions: true, divisionsColor: PdfColors.grey300,
          textStyle: const pw.TextStyle(fontSize: 8),
        ),
      ),
      datasets: [
        pw.BarDataSet(
          color: reportColor,
          width: 35,
          data: List.generate(groups.length, (i) =>
            pw.PointChartValue((i + 1).toDouble(), groups[i].amountCents / 100)),
        ),
      ],
    ),
  );
}
