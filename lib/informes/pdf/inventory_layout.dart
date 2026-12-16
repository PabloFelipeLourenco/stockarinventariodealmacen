import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

const reportColor = PdfColor.fromInt(0xFF245F63);
String money(int cents) => NumberFormat.currency(
    locale: 'es_ES', symbol: '€', decimalDigits: 2).format(cents / 100);

String day(DateTime date) => DateFormat('dd/MM/yyyy', 'es_ES').format(date);

abstract class InventoryLayout {
  String get title;
  String get subtitle;
  List<pw.Widget> buildContent();

  Future<Uint8List> generate(PdfPageFormat format) async {
    final regular = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Regular.ttf'));
    final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
    final document = pw.Document();
    final now = DateFormat('dd/MM/yyyy HH:mm', 'es_ES').format(DateTime.now());
    document.addPage(pw.MultiPage(
      pageFormat: format,
      margin: const pw.EdgeInsets.all(32),
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
      header: (context) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 12),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('StockAR', style: pw.TextStyle(fontSize: 11,
                fontWeight: pw.FontWeight.bold, color: reportColor)),
            pw.Text(title, style: pw.TextStyle(fontSize: 21,
                fontWeight: pw.FontWeight.bold)),
            pw.Text(subtitle, style: const pw.TextStyle(fontSize: 10)),
            pw.Text('Generado: $now', style: const pw.TextStyle(fontSize: 9)),
            pw.Divider(color: reportColor),
          ],
        ),
      ),
      footer: (context) => pw.Column(children: [
        pw.Divider(color: reportColor),
        pw.Align(alignment: pw.Alignment.centerRight,
            child: pw.Text('Página ${context.pageNumber} de ${context.pagesCount}',
                style: const pw.TextStyle(fontSize: 9))),
      ]),
      build: (context) => buildContent(),
    ));
    return document.save();
  }
}

pw.Widget summaryBox(Map<String, String> rows) {
  return pw.Container(
    decoration: const pw.BoxDecoration(color: PdfColors.grey100),
    padding: const pw.EdgeInsets.all(10),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('Resumen', style: pw.TextStyle(fontWeight: pw.FontWeight.bold,
            fontSize: 13, color: reportColor)),
        pw.SizedBox(height: 5),
        for (final row in rows.entries)
          pw.Padding(
            padding: const pw.EdgeInsets.symmetric(vertical: 2),
            child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [pw.Text(row.key), pw.Text(row.value,
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold))]),
          ),
      ],
    ),
  );
}
