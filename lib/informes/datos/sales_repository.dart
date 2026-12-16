import 'dart:convert';
import 'package:flutter/services.dart';
import '../modelos/sale.dart';

abstract class SalesRepository {
  Future<List<Sale>> loadSales();
}

class AssetSalesRepository implements SalesRepository {
  const AssetSalesRepository();

  @override
  Future<List<Sale>> loadSales() async {
    final text = await rootBundle.loadString('assets/data/ventas.json');
    final decoded = jsonDecode(text);
    final rows = decoded is Map ? decoded['ventas'] ?? decoded['sales'] : decoded;
    if (rows is! List) {
      throw const FormatException('El JSON debe contener una lista de ventas');
    }
    return rows.map((row) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException('Venta incorrecta');
      }
      return Sale.fromJson(row);
    }).toList();
  }
}
