// // ------------------ test/workflow_unit_test.dart ------------------
// /*
// Place this test in test/workflow_unit_test.dart and run with `flutter test`.
//
//
// import 'package:flutter_test/flutter_test.dart';
// import 'package:bloc_test/bloc_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:food_workflow/repositories/food_repository.dart';
// import 'package:food_workflow/blocs/restaurant/restaurant_bloc.dart';
// import 'package:food_workflow/blocs/cart/cart_bloc.dart';
// import 'package:food_workflow/models/menu_item.dart';
//
//
// class MockRepo extends Mock implements FoodRepository {}
//
//
// void main() {
// group('RestaurantBloc', () {
// late MockRepo repo;
// setUp(() => repo = MockRepo());
//
//
// blocTest<RestaurantBloc, RestaurantState>(
// 'emits [inProgress, success] when LoadRestaurants succeeds',
// build: () {
// when(() => repo.fetchNearbyRestaurants()).thenAnswer((_) async => []);
// return RestaurantBloc(repository: repo);
// },
// act: (bloc) => bloc.add(LoadRestaurants()),
// expect: () => [isA<RestaurantLoadInProgress>(), isA<RestaurantLoadSuccess>()],
// );
//
//
// blocTest<RestaurantBloc, RestaurantState>(
// 'emits failure when repo throws',
// build: () {
// when(() => repo.fetchNearbyRestaurants()).thenThrow(RepositoryException('nope'));
// return RestaurantBloc(repository: repo);
// },
// act: (bloc) => bloc.add(LoadRestaurants()),
// expect: () => [isA<RestaurantLoadInProgress>(), isA<RestaurantLoadFailure>()],
// );
// });
//
//
// group('CartBloc', () {
// final item = MenuItem(id: '1', name: 'T', description: 'd', price: 100, imageUrl: 'u');
// test('add and update quantity', () {
// final bloc = CartBloc();
// bloc.add(AddToCart(item));
// expectLater(bloc.stream, emits(isA<CartState>()));
// });
// });
// }
// */
