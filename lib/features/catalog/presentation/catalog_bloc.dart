import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/product.dart';
import '../domain/usecases/catalog_usecases.dart';
import '../../../core/usecases/usecase.dart';

sealed class CatalogState { const CatalogState(); }
class CatalogLoading extends CatalogState { const CatalogLoading(); }
class CatalogReady extends CatalogState { final List<Product> products; final String? category; const CatalogReady(this.products, {this.category}); }
class CatalogFailed extends CatalogState { final String message; const CatalogFailed(this.message); }

class CatalogCubit extends Cubit<CatalogState> {
  final GetProducts getProducts;
  final GetProduct getProduct;
  CatalogCubit(this.getProducts, this.getProduct) : super(const CatalogLoading());
  Future<void> load() async {
    if (state is! CatalogReady) emit(const CatalogLoading());
    final result = await getProducts(const NoParams());
    result.fold((failure) => emit(CatalogFailed(failure.message)), (items) => emit(CatalogReady(items)));
  }
  Future<void> loadProduct(String id) async {
    emit(const CatalogLoading());
    final result = await getProduct(id);
    result.fold((failure) => emit(CatalogFailed(failure.message)), (product) => emit(CatalogReady([product])));
  }
  void selectCategory(String? category) {
    final current = state;
    if (current is CatalogReady) emit(CatalogReady(current.products, category: category));
  }
}
