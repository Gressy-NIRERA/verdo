import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id, name, brand, category, weight, image, description;
  final double price, rating;
  final double? oldPrice;
  final int reviews;
  final Map<String, String> nutrition;
  final bool favorite;
  const Product({required this.id, required this.name, required this.brand, required this.category, required this.price, this.oldPrice, required this.weight, required this.image, required this.rating, required this.reviews, required this.description, required this.nutrition, required this.favorite});
  @override
  List<Object?> get props => [id, name, price, category];
}
