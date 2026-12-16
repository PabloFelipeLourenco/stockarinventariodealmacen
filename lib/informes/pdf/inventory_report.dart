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
    return [
      pw.Text('Inventario de ejemplo (precios de prueba).',
          style: const pw.TextStyle(fontSize: 9)),
      pw.SizedBox(height: 8),
      if (products.isEmpty)
        pw.Text('No hay productos que cumplan el filtro.')
      else ...[
        inventoryTableBase(products),
      ],
      pw.SizedBox(height: 15),
      summaryBox({
        'Número de productos': '${products.length}',
      }),
    ];
  }
}
