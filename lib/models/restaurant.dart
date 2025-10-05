import 'package:equatable/equatable.dart';
import 'package:nestafar_assignment_app/models/menu_item.dart';

class Restaurant extends Equatable {
  final String id;
  final String name;
  final String description;
  final double rating;
  final List<MenuItem> menu;
  final bool freeDelivery;
  final int deliveryTime;
  final String imageUrl;
  final bool isVeg;

  const Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.rating,
    required this.menu,
    required this.freeDelivery,
    required this.deliveryTime,
    required this.imageUrl,
    required this.isVeg,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    rating,
    menu,
    freeDelivery,
    deliveryTime,
    imageUrl,
    isVeg,
  ];
}

// import 'package:equatable/equatable.dart';
// import 'menu_item.dart';
//
// class Restaurant extends Equatable {
//   final String id;
//   final String name;
//   final String description;
//   final double rating;
//   final List<MenuItem> menu;
//
//   const Restaurant({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.rating,
//     required this.menu,
//   });
//
//   @override
//   List<Object?> get props => [id, name, description, rating, menu];
// }
