library bloc_restaurant;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/restaurant.dart';
import '../../repositories/food_repository.dart';

part 'restaurant_event.dart';
part 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final FoodRepository repository;

  RestaurantBloc({required this.repository}) : super(RestaurantInitial()) {
    on<LoadRestaurants>(_onLoadRestaurants);
    on<RefreshRestaurants>(_onRefreshRestaurants);
  }

  Future<void> _onLoadRestaurants(
    LoadRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoadInProgress());
    try {
      final list = await repository.fetchNearbyRestaurants();
      emit(RestaurantLoadSuccess(list));
    } catch (e) {
      emit(
        RestaurantLoadFailure(
          e is RepositoryException ? e.message : e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshRestaurants(
    RefreshRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    try {
      final list = await repository.fetchNearbyRestaurants();
      emit(RestaurantLoadSuccess(list));
    } catch (e) {
      // keep previous state but signal an error via failure state
      emit(
        RestaurantLoadFailure(
          e is RepositoryException ? e.message : e.toString(),
        ),
      );
    }
  }
}
