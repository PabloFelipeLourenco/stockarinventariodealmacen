import 'package:flutter/material.dart';
import '../datos/sales_repository.dart';
import '../modelos/sale.dart';
import '../modelos/sales_summary.dart';
import '../pdf/report_template.dart';
import '../pdf/sales_report.dart';
import 'report_preview.dart';

class SalesScreen extends StatefulWidget {
  final SalesRepository repository;
  const SalesScreen({super.key, required this.repository});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  late Future<List<Sale>> salesFuture;
  DateTimeRange? range;

  @override
  void initState() {
    super.initState();
    salesFuture = widget.repository.loadSales();
  }

  Future<void> chooseRange(List<Sale> sales) async {
    // El selector se abre cerca de enero de 2027 con los datos de ejemplo.
    final initial = sales.isEmpty ? DateTime.now() : sales.first.date;
    final dates = [initial, DateTime(2020), DateTime(2035),
      ...sales.map((s) => s.date)]..sort();
    final selected = await showDateRangePicker(
      context: context,
      locale: const Locale('es', 'ES'),
      firstDate: DateTime(dates.first.year, 1, 1),
      lastDate: DateTime(dates.last.year, 12, 31),
      initialDateRange: range ?? DateTimeRange(
        start: DateTime(initial.year, initial.month, 1),
        end: DateTime(initial.year, initial.month + 1, 0),
      ),
    );
    if (selected != null && mounted) setState(() => range = selected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informe de ventas')),
      body: FutureBuilder<List<Sale>>(
        future: salesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: Semantics(liveRegion: true,
              child: Text('Cargando ventas...')));
          }
          if (snapshot.hasError) {
            return Center(child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Semantics(liveRegion: true,
                  child: Text('Error al cargar las ventas: ${snapshot.error}')),
                FilledButton(onPressed: () => setState(() {
                  salesFuture = widget.repository.loadSales();
                }), child: const Text('Reintentar')),
              ]),
            ));
          }
          final all = snapshot.data ?? [];
          final selected = range;
          final filtered = selected == null ? all :
              SalesSummary.filterDates(all, selected.start, selected.end);
          final period = selected == null ? 'Todas las fechas' :
              '${day(selected.start)} - ${day(selected.end)}';
          final january = selected != null &&
              selected.start == DateTime(2027, 1, 1) &&
              selected.end == DateTime(2027, 1, 31);
          return Column(children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(spacing: 8, runSpacing: 4, children: [
                FilledButton.icon(
                  onPressed: () => chooseRange(all),
                  icon: const Icon(Icons.date_range),
                  label: const Text('Elegir periodo'),
                ),
                OutlinedButton(
                  onPressed: range == null ? null : () => setState(() => range = null),
                  child: const Text('Quitar filtro'),
                ),
              ]),
            ),
            Semantics(liveRegion: true,
              child: Text('$period · ${filtered.length} ventas',
                textAlign: TextAlign.center)),
            const SizedBox(height: 6),
            Expanded(child: ReportPreview(
              key: ValueKey(period),
              report: SalesReport(SalesSummary(filtered), period),
              filename: january ? 'informe_ventas_enero_2027.pdf' :
                selected == null ? 'informe_ventas.pdf' : 'informe_ventas_periodo.pdf',
            )),
          ]);
        },
      ),
    );
  }
}
