import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar_assignment_app/blocs/cart/cart_bloc.dart';
import 'package:nestafar_assignment_app/blocs/menu/menu_bloc.dart';
import 'package:nestafar_assignment_app/models/menu_item.dart';

import 'package:nestafar_assignment_app/models/restaurant.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    context.read<MenuBloc>().add(LoadMenu(restaurant.id));
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top image / carousel placeholder
            Stack(
              children: [
                Image.network(
                  restaurant.imageUrl,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  key: Key("restaurantDetailScreenBackBtn"),
                  top: 16,
                  left: 16,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Tapped for more info!")),
                      );
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.more_horiz),
                    ),
                  ),
                ),
              ],
            ),

            // Restaurant info
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      SizedBox(width: 4),
                      Text(
                        '${restaurant.rating}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 16),
                      Icon(Icons.delivery_dining, size: 20),
                      SizedBox(width: 4),
                      Text(restaurant.freeDelivery ? 'Free' : '\$5'),
                      SizedBox(width: 16),
                      Icon(Icons.timer, size: 20),
                      SizedBox(width: 4),
                      Text('${restaurant.deliveryTime} min'),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    restaurant.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(height: 6),
                  Text(
                    restaurant.description,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Category selector (static for now)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  CategoryChip(label: 'Burger', selected: true),
                  CategoryChip(label: 'Sandwich'),
                  CategoryChip(label: 'Pizza'),
                  CategoryChip(label: 'Sandwich'),
                ],
              ),
            ),

            // Menu List
            BlocBuilder<MenuBloc, MenuState>(
              builder: (context, state) {
                if (state is MenuLoadInProgress) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 80.0),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is MenuLoadFailure) {
                  return Column(
                    children: [
                      // vspace
                      const SizedBox(height: 10),

                      // error message
                      Center(child: Text('Error: ${state.message}')),

                      // vspace
                      const SizedBox(height: 10),

                      // Refresh button
                      TextButton(
                        onPressed: () {
                          context.read<MenuBloc>().add(LoadMenu(restaurant.id));
                        },
                        child: Text("Retry"),
                      ),
                    ],
                  );
                }

                if (state is MenuLoadSuccess) {
                  return Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        context.read<MenuBloc>().add(LoadMenu(restaurant.id));
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: state.items.length,
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return MenuItemCard(
                            key: Key("menuCard_$index"),
                            index: index,
                            item: item,
                            restaurantName: restaurant.name,
                          );
                        },
                      ),
                    ),
                  );
                }

                return Container(color: Colors.black);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable category chip widget
class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;

  const CategoryChip({super.key, required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.orange : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(color: selected ? Colors.white : Colors.black),
      ),
    );
  }
}

// Menu Item card
class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final String restaurantName;
  final int index;

  const MenuItemCard({
    super.key,
    required this.index,
    required this.item,
    required this.restaurantName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item.imageUrl,
                height: 70,
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(restaurantName, style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 4),
                  Text('₹ ${item.price.toStringAsFixed(2)}'),
                ],
              ),
            ),
            IconButton(
              key: Key("menuAddBtn_menuCard_$index"),
              onPressed: () {
                context.read<CartBloc>().add(AddToCart(item));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("${item.name} added to cart"),
                    duration: Duration(milliseconds: 300),
                  ),
                );
              },
              icon: Icon(Icons.add_circle_outline, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}
