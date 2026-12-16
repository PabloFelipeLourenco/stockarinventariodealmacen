import 'sale.dart';

class SaleGroup {
  final String category;
  final List<Sale> sales;

  SaleGroup(this.category, this.sales);

  int get lines => sales.length;
  int get units => sales.fold(0, (sum, s) => sum + s.units);
  int get amountCents => sales.fold(0, (sum, s) => sum + s.amountCents);
}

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

  List<SaleGroup> get groups {
    final map = <String, List<Sale>>{};
    for (final sale in sales) {
      map.putIfAbsent(sale.category, () => []).add(sale);
    }
    final result = map.entries.map((e) => SaleGroup(e.key, e.value)).toList();
    result.sort((a, b) {
      final order = b.amountCents.compareTo(a.amountCents);
      return order != 0 ? order : a.category.compareTo(b.category);
    });
    return result;
  }

  int get lines => sales.length;
  int get units => sales.fold(0, (sum, s) => sum + s.units);
  int get baseCents => sales.fold(0, (sum, s) => sum + s.amountCents);
  int get vatCents => (baseCents * 21 / 100).round();
  int get totalCents => baseCents + vatCents;
}
