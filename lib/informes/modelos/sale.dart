class Sale {
  final DateTime date;
  final String customer;
  final String product;
  final String category;
  final int units;
  final int unitPriceCents;

  const Sale(this.date, this.customer, this.product, this.category,
      this.units, this.unitPriceCents);

  int get amountCents => units * unitPriceCents;

  factory Sale.fromJson(Map<String, dynamic> json) {
    String text(String spanish, String english) {
      final value = json[spanish] ?? json[english];
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('Campo incorrecto: $spanish');
      }
      return value.trim();
    }

    num number(dynamic value, String field) {
      final parsed = value is num ? value : num.tryParse(value.toString());
      if (parsed == null || !parsed.isFinite || parsed < 0) {
        throw FormatException('Campo numérico incorrecto: $field');
      }
      return parsed;
    }

    final date = DateTime.tryParse(text('fecha', 'date'));
    if (date == null) throw const FormatException('Fecha incorrecta');
    final units = number(json['unidades'] ?? json['units'] ??
        json['quantity'], 'unidades');
    if (units != units.round() || units == 0) {
      throw const FormatException('Las unidades deben ser enteras positivas');
    }
    final price = number(json['precioUnitario'] ?? json['precio_unitario'] ??
        json['precio'] ?? json['unitPrice'] ?? json['price'], 'precio');
    return Sale(date.toLocal(), text('cliente', 'customer'),
        text('producto', 'product'), text('categoria', 'category'),
        units.toInt(), (price * 100).round());
  }
}
