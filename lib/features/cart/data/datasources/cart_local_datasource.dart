import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../../catalog/data/models/product_model.dart';
import '../../domain/entities/cart_line.dart';

abstract interface class CartLocalDataSource {
  Future<List<CartLine>> read();
  Future<List<CartLine>> write(List<CartLine> lines);
}
class PreferencesCartLocalDataSource implements CartLocalDataSource {
  final SharedPreferences preferences;
  const PreferencesCartLocalDataSource(this.preferences);
  static const key = 'verdo_cart_v1';
  @override
  Future<List<CartLine>> read() async {
    final value = preferences.getString(key);
    if (value == null) return const [];
    final data = jsonDecode(value) as List<dynamic>;
    return data.map((entry) {
      final map = entry as Map<String, dynamic>;
      return CartLine(ProductModel.fromJson(map['product'] as Map<String, dynamic>), map['quantity'] as int);
    }).toList();
  }
  @override
  Future<List<CartLine>> write(List<CartLine> lines) async {
    await preferences.setString(key, jsonEncode(lines.map((line) => {'product': _serialize(line.product), 'quantity': line.quantity}).toList()));
    return lines;
  }
  Map<String, dynamic> _serialize(Product p) => {'id': p.id, 'name': p.name, 'brand': p.brand, 'category': p.category, 'price': p.price, 'oldPrice': p.oldPrice, 'weight': p.weight, 'image': p.image, 'rating': p.rating, 'reviews': p.reviews, 'description': p.description, 'nutrition': p.nutrition, 'favorite': p.favorite};
}
