part of 'cart_bloc.dart';

class CartState extends Equatable {
  final List<OrderItem> items;
  const CartState({required this.items});
  double get subtotal => items.fold(0, (p, e) => p + e.item.price * e.quantity);
  @override
  List<Object?> get props => [items];
}
