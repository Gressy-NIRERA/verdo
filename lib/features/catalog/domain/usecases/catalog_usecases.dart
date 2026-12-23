import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/product.dart';
import '../repositories/catalog_repository.dart';

class GetProducts implements UseCase<List<Product>, NoParams> {
  final CatalogRepository repository;
  const GetProducts(this.repository);
  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) => repository.products();
}
class GetProduct implements UseCase<Product, String> {
  final CatalogRepository repository;
  const GetProduct(this.repository);
  @override
  Future<Either<Failure, Product>> call(String id) => repository.product(id);
}
class SearchProducts implements UseCase<List<Product>, String> {
  final CatalogRepository repository;
  const SearchProducts(this.repository);
  @override
  Future<Either<Failure, List<Product>>> call(String query) => repository.search(query);
}
