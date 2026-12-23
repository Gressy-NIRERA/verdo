import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/cart_line.dart';
import '../repositories/cart_repository.dart';
import '../../../catalog/domain/entities/product.dart';

class GetCart { final CartRepository repository; const GetCart(this.repository); Future<Either<Failure, List<CartLine>>> call() => repository.read(); }
class AddCartItem {
  final CartRepository repository; const AddCartItem(this.repository);
  Future<Either<Failure, List<CartLine>>> call(List<CartLine> lines, Product product) {
    final index = lines.indexWhere((line) => line.product.id == product.id);
    final next = index < 0 ? [...lines, CartLine(product, 1)] : [for (var i = 0; i < lines.length; i++) if (i == index) CartLine(lines[i].product, lines[i].quantity + 1) else lines[i]];
    return repository.save(next);
  }
}
class ChangeCartQuantity {
  final CartRepository repository; const ChangeCartQuantity(this.repository);
  Future<Either<Failure, List<CartLine>>> call(List<CartLine> lines, String id, int delta) {
    final next = [for (final line in lines) if (line.product.id != id || line.quantity + delta > 0) if (line.product.id == id) CartLine(line.product, line.quantity + delta) else line];
    return repository.save(next);
  }
}
class RemoveCartItem {
  final CartRepository repository; const RemoveCartItem(this.repository);
  Future<Either<Failure, List<CartLine>>> call(List<CartLine> lines, String id) => repository.save(lines.where((line) => line.product.id != id).toList());
}
