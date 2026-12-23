import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({required super.id, required super.name, required super.brand, required super.category, required super.price, super.oldPrice, required super.weight, required super.image, required super.rating, required super.reviews, required super.description, required super.nutrition, required super.favorite});
  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] as String, name: json['name'] as String, brand: json['brand'] as String,
    category: json['category'] as String, price: (json['price'] as num).toDouble(),
    oldPrice: (json['oldPrice'] as num?)?.toDouble(), weight: json['weight'] as String,
    image: json['image'] as String, rating: (json['rating'] as num).toDouble(),
    reviews: json['reviews'] as int, description: json['description'] as String,
    nutrition: (json['nutrition'] as Map<String, dynamic>).map((k, v) => MapEntry(k, v as String)),
    favorite: json['favorite'] as bool,
  );
}
