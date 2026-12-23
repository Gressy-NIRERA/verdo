import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_remote_datasource.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remote;
  const CatalogRepositoryImpl(this.remote);
  @override
  Future<Either<Failure, List<Product>>> products() async {
    try { return Right(await remote.getProducts()); } on DataSourceException catch (e) { return Left(DataFailure(e.message)); }
  }
  @override
  Future<Either<Failure, Product>> product(String id) async {
    final result = await products();
    return result.fold(
      (failure) => Left(failure),
      (items) {
        final matches = items.where((item) => item.id == id);
        return matches.isEmpty ? const Left(DataFailure('Produit introuvable.')) : Right(matches.first);
      },
    );
  }
  @override
  Future<Either<Failure, List<Product>>> search(String query) async {
    final result = await products();
    final normalized = query.trim().toLowerCase();
    return result.map((items) => items.where((p) => p.name.toLowerCase().contains(normalized) || p.category.toLowerCase().contains(normalized)).toList());
  }
}
