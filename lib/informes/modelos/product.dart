class Product {
  final String code;
  final String name;
  final String category;
  final int stock;
  final double unitPrice;
  final int minimumStock;

  const Product(this.code, this.name, this.category, this.stock,
      this.unitPrice, this.minimumStock);

  bool get lowStock => stock < minimumStock;
  int get valueCents => stock * (unitPrice * 100).round();
}
