import 'package:equatable/equatable.dart';
import 'menu_item.dart';

class OrderItem extends Equatable {
  final MenuItem item;
  final int quantity;

  const OrderItem({required this.item, required this.quantity});

  OrderItem copyWith({int? quantity}) =>
      OrderItem(item: item, quantity: quantity ?? this.quantity);

  @override
  List<Object?> get props => [item, quantity];
}

class Order extends Equatable {
  final String id;
  final String restaurantId;
  final List<OrderItem> items;
  final double deliveryFee;
  final double tax;

  const Order({
    required this.id,
    required this.restaurantId,
    required this.items,
    required this.deliveryFee,
    required this.tax,
  });

  double get subtotal => items.fold(0, (p, e) => p + e.item.price * e.quantity);
  double get total => subtotal + deliveryFee + tax;

  @override
  List<Object?> get props => [id, restaurantId, items, deliveryFee, tax];
}
