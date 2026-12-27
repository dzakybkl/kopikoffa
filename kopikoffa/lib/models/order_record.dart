import 'cart_item.dart';

class OrderRecord {
  OrderRecord({
    required this.code,
    required this.date,
    required List<CartItem> items,
    required this.subtotal,
    required this.tax,
    required this.total,
  }) : items = List<CartItem>.unmodifiable(items);

  final String code;
  final DateTime date;
  final List<CartItem> items;
  final int subtotal;
  final int tax;
  final int total;

  int get itemCount {
    return items.fold<int>(0, (int sum, CartItem item) => sum + item.quantity);
  }
}
