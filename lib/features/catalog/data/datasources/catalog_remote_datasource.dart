import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/product_model.dart';

abstract interface class CatalogRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class MockCatalogRemoteDataSource implements CatalogRemoteDataSource {
  final AssetBundle bundle;
  const MockCatalogRemoteDataSource(this.bundle);
  @override
  Future<List<ProductModel>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    try {
      final jsonText = await bundle.loadString('assets/data/products.json');
      return (jsonDecode(jsonText) as List<dynamic>).map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      throw const DataSourceException('Impossible de charger les produits.');
    }
  }
}
