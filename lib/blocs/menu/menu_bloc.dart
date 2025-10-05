library bloc_menu;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/menu_item.dart';
import '../../repositories/food_repository.dart';

part 'menu_event.dart';
part 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final FoodRepository repository;
  MenuBloc({required this.repository}) : super(MenuInitial()) {
    on<LoadMenu>(_onLoadMenu);
  }

  Future<void> _onLoadMenu(LoadMenu event, Emitter<MenuState> emit) async {
    emit(MenuLoadInProgress());
    try {
      final menu = await repository.fetchMenu(event.restaurantId);
      emit(MenuLoadSuccess(menu));
    } catch (e) {
      emit(
        MenuLoadFailure(e is RepositoryException ? e.message : e.toString()),
      );
    }
  }
}
