import 'package:pdf/widgets.dart' as pw;
import '../modelos/product.dart';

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

