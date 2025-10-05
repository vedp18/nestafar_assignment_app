import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar_assignment_app/repositories/food_repository.dart';
import 'package:nestafar_assignment_app/blocs/restaurant/restaurant_bloc.dart';
import 'package:nestafar_assignment_app/blocs/menu/menu_bloc.dart';
import 'package:nestafar_assignment_app/blocs/cart/cart_bloc.dart';
import 'package:nestafar_assignment_app/ui/screens/cart_screen.dart';
import 'package:nestafar_assignment_app/ui/screens/restaurant_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 50,
        leading: Container(
          margin: EdgeInsets.only(left: 14),
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color.fromRGBO(236, 240, 244, 1),
          ),
          child: GestureDetector(
            onTap: () {
              // optional drawer or menu
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Menu tapped')));
            },
            child: const Icon(Icons.menu),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DELIVER TO',
              style: TextStyle(
                color: Color.fromRGBO(252, 110, 42, 1),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),

            // vspace
            const SizedBox(height: 3),

            Text(
              'Ved\'s office',
              style: TextStyle(
                color: Color.fromRGBO(103, 103, 103, 1),
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          // Cart button with dynamic badge (uses your CartBloc state)
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              // compute total quantity from items
              final itemCount = state.items.fold<int>(
                0,
                (p, e) => p + e.quantity,
              );

              return GestureDetector(
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const CartScreen()));
                },
                child: Stack(
                  key: Key("cartBtn"),
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(24, 28, 46, 1),
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: Colors.white,
                      ),
                    ),
                    if (itemCount > 0)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.red,
                          child: Text(
                            itemCount.toString(),
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),

          // vspace
          const SizedBox(width: 14),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<RestaurantBloc>().add(RefreshRestaurants());
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting
              Row(
                children: [
                  Text('Hey Ved,', style: theme.textTheme.bodyLarge),

                  // hspace
                  const SizedBox(width: 2),

                  Text(
                    'Good Afternoon!',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // vspace
              const SizedBox(height: 16),

              // Search Bar (tappable, not editable here)
              GestureDetector(
                onTap: () {
                  // optional drawer or menu
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Menu tapped')));
                },
                child: Card(
                  elevation: 3,
                  child: Container(
                    height: 62,
                    // width: 327,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(255, 118, 34, 0.01),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.search,
                          color: Color.fromRGBO(152, 168, 184, 1),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Search dishes, restaurants",
                          style: TextStyle(
                            color: Color.fromRGBO(103, 103, 103, 1),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // vspace
              const SizedBox(height: 18),

              // Open Restaurants header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Open Restaurants',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextButton(onPressed: () {}, child: const Text('See All')),
                ],
              ),
              const SizedBox(height: 5),

              // Restaurants list (from RestaurantBloc)
              BlocBuilder<RestaurantBloc, RestaurantState>(
                builder: (context, state) {
                  if (state is RestaurantLoadInProgress) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else if (state is RestaurantLoadSuccess) {
                    final currentRestaurants = state.restaurants;

                    // Render a column of styled cards
                    return Column(
                      children: currentRestaurants.asMap().entries.map((entry) {
                        final index = entry.key;
                        final r = entry.value;
                        final imageUrl = (r.imageUrl.isNotEmpty
                            ? r.imageUrl
                            : r.menu.first.imageUrl);
                        return GestureDetector(
                          key: Key("restaurantCard_$index"),
                          onTap: () async {
                            final menuBloc = MenuBloc(
                              repository: context.read<FoodRepository>(),
                            );
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: menuBloc,
                                  child: RestaurantDetailScreen(restaurant: r),
                                ),
                              ),
                            );
                            menuBloc.close();
                          },
                          child: Card(
                            margin: const EdgeInsets.only(bottom: 20),
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(255, 118, 34, 0.01),
                                // color: theme.colorScheme.surface,
                              ),
                              child: Column(
                                children: [
                                  // image
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(16),
                                    ),
                                    child:
                                        (imageUrl != null &&
                                            imageUrl.isNotEmpty)
                                        ? Image.network(
                                            imageUrl,
                                            height: 140,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, _, _) =>
                                                Container(
                                                  height: 140,
                                                  color: Colors.grey.shade300,
                                                ),
                                          )
                                        : Container(
                                            height: 140,
                                            color: Colors.grey.shade300,
                                          ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              r.name,
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.normal,
                                                color: Color.fromRGBO(
                                                  24,
                                                  28,
                                                  46,
                                                  1,
                                                ),
                                              ),
                                            ),

                                            // Veg - Non Veg
                                            Row(
                                              children: [
                                                r.isVeg
                                                    ? Text(
                                                        "Veg",
                                                        style: TextStyle(
                                                          color: Color.fromRGBO(
                                                            30,
                                                            131,
                                                            42,
                                                            1,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      )
                                                    : Text(
                                                        "Non Veg",
                                                        style: TextStyle(
                                                          color: Color.fromRGBO(
                                                            148,
                                                            74,
                                                            40,
                                                            1,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      ),

                                                // hspace
                                                const SizedBox(width: 5),

                                                // icon
                                                SizedBox(
                                                  child: Image.asset(
                                                    r.isVeg
                                                        ? "assets/icons/veg_icon.png"
                                                        : "assets/icons/non_veg_icon.png",
                                                    width: 14,
                                                    height: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          r.description,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,
                                            color: Color.fromRGBO(
                                              160,
                                              165,
                                              186,
                                              1,
                                            ),
                                          ),
                                          // theme.textTheme.bodyMedium
                                          //     ?.copyWith(
                                          //       color: theme
                                          //           .colorScheme
                                          //           .onSurfaceVariant,
                                          //     ),
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              r.rating.toStringAsFixed(1),
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            const SizedBox(width: 14),
                                            const Icon(
                                              Icons.delivery_dining,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              'Free',
                                              style: theme.textTheme.bodySmall,
                                            ),
                                            const SizedBox(width: 14),
                                            const Icon(
                                              Icons.access_time,
                                              size: 18,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              '20 min',
                                              style: theme.textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  } else if (state is RestaurantLoadFailure) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Column(
                          children: [
                            Text(
                              'Failed to load restaurants',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.red,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<RestaurantBloc>()
                                  .add(LoadRestaurants()),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              const SizedBox(
                height: 40,
              ), // bottom spacing so FAB or content isn't hidden
            ],
          ),
        ),
      ),
    );
  }
}
