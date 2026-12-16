import 'sale.dart';

class SalesSummary {
  final List<Sale> sales;

  SalesSummary(this.sales);

  static List<Sale> filterDates(
      List<Sale> sales, DateTime start, DateTime end) {
    final first = DateTime(start.year, start.month, start.day);
    // El día siguiente es el límite excluido: incluye todo el último día.
    final next = DateTime(end.year, end.month, end.day + 1);
    return sales.where((s) {
      final date = s.date.toLocal();
      return !date.isBefore(first) && date.isBefore(next);
    }).toList();
  }

}
