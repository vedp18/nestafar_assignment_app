import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/restaurant.dart';
import '../models/menu_item.dart';
import '../models/order.dart';

class RepositoryException implements Exception {
  final String message;
  RepositoryException(this.message);
  @override
  String toString() => 'RepositoryException: $message';
}

abstract class FoodRepository {
  Future<List<Restaurant>> fetchNearbyRestaurants();
  Future<List<MenuItem>> fetchMenu(String restaurantId);
  Future<Order> placeOrder(Order order);
}

// In-memory fake implementation with simulated latency and errors
class InMemoryFoodRepository implements FoodRepository {
  final _uuid = Uuid();

  final List<Restaurant> _restaurants = [];

  InMemoryFoodRepository() {
    // Seed sample data
    _restaurants.addAll(
      List.generate(4, (i) {
        final menu = List.generate(5, (j) {
          return MenuItem(
            id: 'm-$i-$j',
            name: 'Dish ${i + 1}-${j + 1}',
            description: 'Tasty dish ${j + 1} from restaurant ${i + 1}',
            price: 80 + (i + j) * 20.0,
            imageUrl: 'https://picsum.photos/seed/${i}_$j/200/120',
          );
        });
        return Restaurant(
          id: 'r-$i',
          name: 'Restaurant no. ${i + 1}',
          description: 'Local favourite with fresh ingredients',
          rating: 4.0 + (i % 5) * 0.2,
          menu: menu,
          deliveryTime: 10 * i + i,
          freeDelivery: i % 2 == 0 ? true : false,
          imageUrl: 'https://picsum.photos/seed/$i/200/120',
          isVeg: i % 2 != 0 ? true : false,
        );
      }),
    );
  }

  Future<T> _simulateNetwork<T>(
    T Function() fn, {
    int minMs = 300,
    int maxMs = 900,
  }) async {
    final delay = Duration(milliseconds: minMs + (maxMs - minMs) ~/ 2);
    await Future.delayed(delay);
    // simulated failure 10% chance
    if (DateTime.now().millisecondsSinceEpoch % 10 == 7) {
      throw RepositoryException('Network error: failed to reach server');
    }
    return fn();
  }

  @override
  Future<List<Restaurant>> fetchNearbyRestaurants() async {
    return _simulateNetwork(() => _restaurants);
  }

  @override
  Future<List<MenuItem>> fetchMenu(String restaurantId) async {
    return _simulateNetwork(
      () => _restaurants.firstWhere((r) => r.id == restaurantId).menu,
    );
  }

  @override
  Future<Order> placeOrder(Order order) async {
    return _simulateNetwork(() {
      if (order.items.isEmpty) {
        throw RepositoryException('Cannot place empty order');
      }

      // simulate assigned id and small tax/delivery
      final created = Order(
        id: _uuid.v4(),
        restaurantId: order.restaurantId,
        items: order.items,
        deliveryFee: 30.0,
        tax: (order.subtotal * 0.05),
      );
      return created;
    });
  }
}
