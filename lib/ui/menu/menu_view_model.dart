import 'package:flutter/foundation.dart';
import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  final MenuRepository _repository;

  MenuViewModel({MenuRepository? repository})
      : _repository = repository ?? const MenuRepository() {
    _allMenus = _repository.getMenus();
    if (_allMenus.isNotEmpty) {
      _selectedMenu = _allMenus.first;
    }
  }

  late final List<MenuItem> _allMenus;
  String _selectedCategory = 'Semua';
  MenuItem? _selectedMenu;
  final Map<String, int> _orders = {};

  List<String> get categories {
    final cats = _allMenus.map((e) => e.kategori).toSet().toList();
    return ['Semua', ...cats];
  }

  String get selectedCategory => _selectedCategory;
  MenuItem? get selectedMenu => _selectedMenu;

  List<MenuItem> get filteredMenus {
    if (_selectedCategory == 'Semua') return _allMenus;
    return _allMenus.where((m) => m.kategori == _selectedCategory).toList();
  }

  Map<MenuItem, int> get orderItems {
    final Map<MenuItem, int> result = {};
    for (final entry in _orders.entries) {
      final item = _allMenus.firstWhere((m) => m.id == entry.key);
      result[item] = entry.value;
    }
    return result;
  }

  int get totalItemCount =>
      _orders.values.fold(0, (sum, qty) => sum + qty);

  int get totalPrice {
    int total = 0;
    for (final entry in _orders.entries) {
      final item = _allMenus.firstWhere((m) => m.id == entry.key);
      total += item.harga * entry.value;
    }
    return total;
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    final filtered = filteredMenus;
    if (filtered.isNotEmpty &&
        (_selectedMenu == null || !filtered.contains(_selectedMenu))) {
      _selectedMenu = filtered.first;
    }
    notifyListeners();
  }

  void selectMenu(MenuItem item) {
    _selectedMenu = item;
    notifyListeners();
  }

  void addOrder(MenuItem item) {
    _orders[item.id] = (_orders[item.id] ?? 0) + 1;
    notifyListeners();
  }

  void decrementOrder(MenuItem item) {
    final current = _orders[item.id] ?? 0;
    if (current <= 1) {
      _orders.remove(item.id);
    } else {
      _orders[item.id] = current - 1;
    }
    notifyListeners();
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }
}