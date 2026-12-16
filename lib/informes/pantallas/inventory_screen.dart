import 'package:flutter/material.dart';
import '../datos/inventario_datos.dart';
import '../pdf/inventory_report.dart';
import 'report_preview.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  String category = 'Todas';
  bool lowOnly = false;

  @override
  Widget build(BuildContext context) {
    final filtered = filterProducts(category, lowOnly);
    final categories = ['Todas', ...products.map((p) => p.category).toSet()];
    return Scaffold(
      appBar: AppBar(title: const Text('Informe de inventario')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: DropdownButtonFormField<String>(
              initialValue: category,
              decoration: const InputDecoration(labelText: 'Categoría'),
              items: categories.map((c) => DropdownMenuItem(
                value: c, child: Text(c))).toList(),
              onChanged: (value) => setState(() => category = value!),
            ),
          ),
          SwitchListTile(
            title: const Text('Solo stock bajo'),
            value: lowOnly,
            onChanged: (value) => setState(() => lowOnly = value),
          ),
          Semantics(
            liveRegion: true,
            child: Text('${filtered.length} productos encontrados'),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: ReportPreview(
              key: ValueKey('$category-$lowOnly'),
              report: InventoryReport(filtered, category, lowOnly),
              filename: lowOnly
                  ? 'informe_inventario_stock_bajo.pdf'
                  : 'informe_inventario.pdf',
            ),
          ),
        ],
      ),
    );
  }
}
