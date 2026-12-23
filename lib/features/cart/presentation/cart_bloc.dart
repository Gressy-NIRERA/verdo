import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../catalog/domain/entities/product.dart';
import '../domain/entities/cart_line.dart';
import '../domain/usecases/cart_usecases.dart';

class CartState {
  final List<CartLine> lines;
  final bool loading;
  final String? error;
  const CartState({this.lines = const [], this.loading = true, this.error});
  int get count => lines.fold(0, (sum, line) => sum + line.quantity);
  double get total => lines.fold(0, (sum, line) => sum + line.subtotal);
}

class CartCubit extends Cubit<CartState> {
  final GetCart getCart;
  final AddCartItem addCartItem;
  final ChangeCartQuantity changeQuantity;
  final RemoveCartItem removeCartItem;
  Future<void> _writeQueue = Future<void>.value();
  CartCubit(this.getCart, this.addCartItem, this.changeQuantity, this.removeCartItem) : super(const CartState());
  Future<void> load() async { final result = await getCart(); result.fold((f) => emit(CartState(lines: state.lines, loading: false, error: f.message)), (lines) => emit(CartState(lines: lines, loading: false))); }
  Future<void> add(Product product) => _enqueue((lines) => addCartItem(lines, product));
  Future<void> increment(String id) => _enqueue((lines) => changeQuantity(lines, id, 1));
  Future<void> decrement(String id) => _enqueue((lines) => changeQuantity(lines, id, -1));
  Future<void> remove(String id) => _enqueue((lines) => removeCartItem(lines, id));
  Future<void> _enqueue(Future<Either<Failure, List<CartLine>>> Function(List<CartLine>) action) {
    _writeQueue = _writeQueue.then((_) async {
      final result = await action(state.lines);
      result.fold(
        (failure) => emit(CartState(lines: state.lines, loading: false, error: failure.message)),
        (lines) => emit(CartState(lines: lines, loading: false)),
      );
    });
    return _writeQueue;
  }
}
