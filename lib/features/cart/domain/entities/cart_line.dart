import 'package:equatable/equatable.dart';
import '../../../catalog/domain/entities/product.dart';

class CartLine extends Equatable {
  final Product product;
  final int quantity;
  const CartLine(this.product, this.quantity);
  double get subtotal => product.price * quantity;
  @override
  List<Object> get props => [product.id, quantity];
}
