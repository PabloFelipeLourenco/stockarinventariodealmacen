import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import '../pdf/inventory_layout.dart';

class ReportPreview extends StatelessWidget {
  final InventoryLayout report;
  final String filename;

  const ReportPreview({super.key, required this.report, required this.filename});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PdfPreview(
            build: report.generate,
            initialPageFormat: PdfPageFormat.a4,
            pdfFileName: filename,
            canChangePageFormat: false,
            canChangeOrientation: false,
            canDebug: false,
            shouldRepaint: true,
            loadingWidget: const Center(child: Text('Generando PDF...')),
            onError: (context, error) => Center(
              child: Semantics(liveRegion: true,
                child: Text('No se pudo generar el PDF: $error')),
            ),
            onPrintError: (context, error) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Error al imprimir: $error'))),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: FilledButton.icon(
              icon: const Icon(Icons.save_alt),
              label: const Text('Guardar PDF'),
              onPressed: () async {
                try {
                  // En Android se elige «Guardar como PDF» en el diálogo.
                  await Printing.layoutPdf(
                    name: filename, format: PdfPageFormat.a4,
                    onLayout: report.generate,
                  );
                } catch (error) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('No se pudo guardar: $error')));
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
