import 'menu_item.dart';

class CartItem {
  const CartItem({
    required this.menu,
    this.quantity = 1,
    this.notes = '',
  });

  final MenuItem menu;
  final int quantity;
  final String notes;

  int get lineTotal => menu.price * quantity;

  CartItem copyWith({int? quantity, String? notes}) {
    return CartItem(
      menu: menu,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
    );
  }
}
