part of 'menu_bloc.dart';

abstract class MenuState extends Equatable {
  const MenuState();
  @override
  List<Object?> get props => [];
}

class MenuInitial extends MenuState {}

class MenuLoadInProgress extends MenuState {}

class MenuLoadSuccess extends MenuState {
  final List<MenuItem> items;
  const MenuLoadSuccess(this.items);
  @override
  List<Object?> get props => [items];
}

class MenuLoadFailure extends MenuState {
  final String message;
  const MenuLoadFailure(this.message);
  @override
  List<Object?> get props => [message];
}
