import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nestafar_assignment_app/ui/screens/home_screen.dart';
import 'repositories/food_repository.dart';
import 'blocs/restaurant/restaurant_bloc.dart';
import 'blocs/cart/cart_bloc.dart';

void main() {
  final repo = InMemoryFoodRepository();
  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  final FoodRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider<FoodRepository>.value(value: repository)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                RestaurantBloc(repository: repository)..add(LoadRestaurants()),
          ),
          BlocProvider(create: (_) => CartBloc()),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Food Workflow Demo',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Color.fromRGBO(255, 118, 34, 1),
            ),
            appBarTheme: const AppBarTheme(centerTitle: true),
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
