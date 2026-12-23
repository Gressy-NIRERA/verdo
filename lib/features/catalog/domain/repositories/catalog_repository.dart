import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/product.dart';

abstract interface class CatalogRepository {
  Future<Either<Failure, List<Product>>> products();
  Future<Either<Failure, Product>> product(String id);
  Future<Either<Failure, List<Product>>> search(String query);
}
