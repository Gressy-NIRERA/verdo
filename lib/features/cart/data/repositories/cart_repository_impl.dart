import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/cart_line.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource local;
  const CartRepositoryImpl(this.local);
  @override
  Future<Either<Failure, List<CartLine>>> read() async {
    try { return Right(await local.read()); } catch (_) { return const Left(CacheFailure('Le panier enregistré est illisible.')); }
  }
  @override
  Future<Either<Failure, List<CartLine>>> save(List<CartLine> lines) async {
    try { return Right(await local.write(lines)); } catch (_) { return const Left(CacheFailure('Impossible d’enregistrer le panier.')); }
  }
}
