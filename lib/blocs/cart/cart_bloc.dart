import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nestafar_assignment_app/models/menu_item.dart';
import 'package:nestafar_assignment_app/models/order.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState(items: [])) {
    on<AddToCart>(_onAdd);
    on<RemoveFromCart>(_onRemove);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClear);
  }

  void _onAdd(AddToCart event, Emitter<CartState> emit) {
    final existing = state.items
        .where((oi) => oi.item.id == event.item.id)
        .toList();
    List<OrderItem> next = state.items.toList();
    if (existing.isEmpty) {
      next.add(OrderItem(item: event.item, quantity: 1));
    } else {
      next = next
          .map(
            (oi) => oi.item.id == event.item.id
                ? oi.copyWith(quantity: oi.quantity + 1)
                : oi,
          )
          .toList();
    }
    emit(CartState(items: next));
  }

  void _onRemove(RemoveFromCart event, Emitter<CartState> emit) {
    final next = state.items.where((oi) => oi.item.id != event.itemId).toList();
    emit(CartState(items: next));
  }

  void _onUpdateQuantity(UpdateQuantity event, Emitter<CartState> emit) {
    final next = state.items
        .map((oi) {
          if (oi.item.id == event.itemId) {
            final q = event.quantity <= 0 ? 0 : event.quantity;
            return oi.copyWith(quantity: q);
          }
          return oi;
        })
        .where((oi) => oi.quantity > 0)
        .toList();
    emit(CartState(items: next));
  }

  void _onClear(ClearCart event, Emitter<CartState> emit) {
    emit(const CartState(items: []));
  }
}
