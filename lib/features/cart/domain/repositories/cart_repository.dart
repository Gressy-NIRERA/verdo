import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/cart_line.dart';

abstract interface class CartRepository {
  Future<Either<Failure, List<CartLine>>> read();
  Future<Either<Failure, List<CartLine>>> save(List<CartLine> lines);
}
