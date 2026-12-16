import 'package:pdf/widgets.dart' as pw;
import '../modelos/product.dart';
import 'inventory_table.dart';
import 'inventory_layout.dart';

class InventoryReport extends InventoryLayout {
  final List<Product> products;
  final String category;
  final bool lowOnly;

  InventoryReport(this.products, this.category, this.lowOnly);

  @override
  String get title => 'Informe de inventario';

  @override
  String get subtitle =>
      'Categoría: $category | Solo stock bajo: ${lowOnly ? "Sí" : "No"}';

  @override
  List<pw.Widget> buildContent() {
    final units = products.fold<int>(0, (sum, p) => sum + p.stock);
    final low = products.where((p) => p.lowStock).length;
    final value = products.fold<int>(0, (sum, p) => sum + p.valueCents);
    return [
      pw.Text('Inventario de ejemplo (precios de prueba).',
          style: const pw.TextStyle(fontSize: 9)),
      pw.SizedBox(height: 8),
      if (products.isEmpty)
        pw.Text('No hay productos que cumplan el filtro.')
      else ...[
        inventoryTable(products),
        pw.SizedBox(height: 5),
        pw.Text('Filas rojas: stock inferior al mínimo.',
          style: const pw.TextStyle(fontSize: 9)),
      ],
      pw.SizedBox(height: 15),
      summaryBox({
        'Número de productos': '${products.length}',
        'Unidades totales': '$units',
        'Productos con stock bajo': '$low',
        'Valor total del inventario': money(value),
      }),
    ];
  }
}
