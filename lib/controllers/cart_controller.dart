import 'package:get/get.dart';
import 'package:zartek/models/dish_model.dart';

class CartItem {
  final DishModel dish;
  int quantity;

  CartItem({required this.dish, required this.quantity});
}

class CartController extends GetxController {
  var items = <int, CartItem>{}.obs;

  void add(DishModel dish) {
    final existing = items[dish.id];
    if (existing == null) {
      items[dish.id] = CartItem(dish: dish, quantity: 1);
    } else {
      existing.quantity += 1;
      items[dish.id] = existing;
    }
    items.refresh();
  }

  void remove(DishModel dish) {
    final existing = items[dish.id];
    if (existing == null) return;
    existing.quantity -= 1;
    if (existing.quantity <= 0) {
      items.remove(dish.id);
    } else {
      items[dish.id] = existing;
    }
    items.refresh();
  }

  int quantityFor(int dishId) => items[dishId]?.quantity ?? 0;

  int get totalItems =>
      items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => items.values.fold(0, (sum, item) {
    final price = double.tryParse(item.dish.price) ?? 0;
    return sum + price * item.quantity;
  });

  List<CartItem> get cartItems => items.values.toList();

  void clear() => items.clear();
}
