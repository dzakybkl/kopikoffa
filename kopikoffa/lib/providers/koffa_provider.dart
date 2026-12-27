import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/cafe_table.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order_record.dart';

class KoffaProvider extends ChangeNotifier {
  KoffaProvider()
    : _tables = List<CafeTable>.from(dummyTables),
      _arrivalDate = DateTime(2026, 12, 7),
      _arrivalTime = const TimeOfDay(hour: 13, minute: 0);

  static const String defaultCustomerName = 'Yoga Kurniawan';
  static const String defaultCustomerPhone = '085912524632';
  static const String defaultSelectedTableId = '03';

  bool _isLoggedIn = false;
  String _username = '';
  int _currentTabIndex = 0;
  List<CafeTable> _tables;
  String? _selectedTableId = defaultSelectedTableId;
  DateTime _arrivalDate;
  TimeOfDay _arrivalTime;
  String _customerName = defaultCustomerName;
  String _customerPhone = defaultCustomerPhone;
  bool _isCustomerNameEdited = false;
  final List<CartItem> _cartItems = <CartItem>[];
  final List<OrderRecord> _orders = <OrderRecord>[
    OrderRecord(
      code: '#SL-015',
      date: DateTime(2026, 12, 6),
      items: <CartItem>[
        CartItem(menu: dummyMenuItems[0], quantity: 3),
        CartItem(menu: dummyMenuItems[3]),
      ],
      subtotal: 109000,
      tax: 10900,
      total: 119900,
    ),
  ];
  int _nextOrderNumber = 24;

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;
  int get currentTabIndex => _currentTabIndex;
  List<CafeTable> get tables => List<CafeTable>.unmodifiable(_tables);
  String? get selectedTableId => _selectedTableId;
  DateTime get arrivalDate => _arrivalDate;
  TimeOfDay get arrivalTime => _arrivalTime;
  String get customerName => _customerName;
  String get customerPhone => _customerPhone;
  List<CartItem> get cartItems => List<CartItem>.unmodifiable(_cartItems);
  List<OrderRecord> get orders => List<OrderRecord>.unmodifiable(_orders);

  CafeTable? get selectedTable {
    for (final CafeTable table in _tables) {
      if (table.id == _selectedTableId) return table;
    }
    return null;
  }

  int get availableTableCount {
    return _tables.where((CafeTable table) => table.isAvailable).length;
  }

  OrderRecord? get latestOrder => _orders.isEmpty ? null : _orders.first;

  int get totalItemCount {
    return _cartItems.fold<int>(0, (int sum, CartItem item) => sum + item.quantity);
  }

  int get subtotal {
    return _cartItems.fold<int>(0, (int sum, CartItem item) => sum + item.lineTotal);
  }

  int get taxAmount => (subtotal * 0.10).round();

  int get totalAmount => subtotal + taxAmount;

  int get minOrderTarget => selectedTable?.minOrder ?? 0;

  bool get isMinOrderMet => totalAmount >= minOrderTarget;

  int get minOrderDeficit => isMinOrderMet ? 0 : minOrderTarget - totalAmount;

  double get minOrderProgress {
    if (minOrderTarget <= 0) return 1.0;
    return (totalAmount / minOrderTarget).clamp(0.0, 1.0).toDouble();
  }

  void loginWithUsername(String username) {
    final String trimmed = username.trim();
    _isLoggedIn = true;
    _username = trimmed;
    if (!_isCustomerNameEdited && trimmed.isNotEmpty) {
      _customerName = trimmed;
    }
    notifyListeners();
  }

  void loginWithGoogle() {
    _isLoggedIn = true;
    _username = defaultCustomerName;
    _customerName = defaultCustomerName;
    _isCustomerNameEdited = false;
    notifyListeners();
  }

  void setTabIndex(int index) {
    if (index < 0 || index > 2 || _currentTabIndex == index) return;
    _currentTabIndex = index;
    notifyListeners();
  }

  void setSelectedTable(String tableId) {
    for (final CafeTable table in _tables) {
      if (table.id != tableId) continue;
      if (!table.isAvailable || _selectedTableId == tableId) return;
      _selectedTableId = tableId;
      notifyListeners();
      return;
    }
  }

  void setArrivalDate(DateTime date) {
    final DateTime normalized = DateTime(date.year, date.month, date.day);
    if (_arrivalDate == normalized) return;
    _arrivalDate = normalized;
    notifyListeners();
  }

  void setArrivalTime(TimeOfDay time) {
    if (_arrivalTime == time) return;
    _arrivalTime = time;
    notifyListeners();
  }

  void updateCustomerName(String name) {
    _isCustomerNameEdited = true;
    if (_customerName == name) return;
    _customerName = name;
    notifyListeners();
  }

  void updateCustomerPhone(String phone) {
    final String digits = phone.replaceAll(RegExp(r'\D'), '');
    if (_customerPhone == digits) return;
    _customerPhone = digits;
    notifyListeners();
  }

  void tambahItem(MenuItem menu) {
    final int index = _cartItems.indexWhere(
      (CartItem item) => item.menu.id == menu.id,
    );
    if (index == -1) {
      _cartItems.add(CartItem(menu: menu));
    } else {
      final CartItem current = _cartItems[index];
      _cartItems[index] = current.copyWith(quantity: current.quantity + 1);
    }
    notifyListeners();
  }

  void kurangiItem(MenuItem menu) {
    final int index = _cartItems.indexWhere(
      (CartItem item) => item.menu.id == menu.id,
    );
    if (index == -1) return;
    final CartItem current = _cartItems[index];
    if (current.quantity <= 1) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index] = current.copyWith(quantity: current.quantity - 1);
    }
    notifyListeners();
  }

  void hapusItem(MenuItem menu) {
    final int before = _cartItems.length;
    _cartItems.removeWhere((CartItem item) => item.menu.id == menu.id);
    if (_cartItems.length != before) {
      notifyListeners();
    }
  }

  void ubahCatatanItem(MenuItem menu, String notes) {
    final int index = _cartItems.indexWhere(
      (CartItem item) => item.menu.id == menu.id,
    );
    if (index == -1) return;
    final CartItem current = _cartItems[index];
    if (current.notes == notes) return;
    _cartItems[index] = current.copyWith(notes: notes);
    notifyListeners();
  }

  int getItemQuantity(MenuItem menu) {
    for (final CartItem item in _cartItems) {
      if (item.menu.id == menu.id) return item.quantity;
    }
    return 0;
  }

  void completeCheckout() {
    final CafeTable? table = selectedTable;
    if (_cartItems.isEmpty || table == null || !isMinOrderMet) return;

    final OrderRecord order = OrderRecord(
      code: '#SL-${_nextOrderNumber.toString().padLeft(3, '0')}',
      date: _arrivalDate,
      items: _cartItems.map((CartItem item) => item.copyWith()).toList(),
      subtotal: subtotal,
      tax: taxAmount,
      total: totalAmount,
    );

    _nextOrderNumber += 1;
    _orders.insert(0, order);

    _tables = <CafeTable>[
      for (final CafeTable current in _tables)
        if (current.id == table.id)
          current.copyWith(status: TableStatus.occupied)
        else
          current,
    ];

    _cartItems.clear();

    if (_selectedTableId == table.id) {
      CafeTable? nextAvailable;
      for (final CafeTable current in _tables) {
        if (current.isAvailable) {
          nextAvailable = current;
          break;
        }
      }
      _selectedTableId = nextAvailable?.id;
    }

    _currentTabIndex = 2;
    notifyListeners();
  }
}
