import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:verdo/core/errors/failures.dart';
import 'package:verdo/features/catalog/domain/entities/product.dart';
import 'package:verdo/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:verdo/features/catalog/domain/usecases/catalog_usecases.dart';
import 'package:verdo/features/catalog/presentation/catalog_bloc.dart';

class MockCatalogRepository extends Mock implements CatalogRepository {}

const product = Product(id: 'p1', name: 'Bowl vert', brand: 'Verdo', category: 'Repas', price: 8, weight: '300 g', image: 'bowl', rating: 4.8, reviews: 8, description: 'Un bowl frais.', nutrition: {'Protéines': '12 g'}, favorite: true);

void main() {
  late MockCatalogRepository repository;
  late CatalogCubit cubit;
  setUp(() {
    repository = MockCatalogRepository();
    cubit = CatalogCubit(GetProducts(repository), GetProduct(repository));
  });
  tearDown(() => cubit.close());

  blocTest<CatalogCubit, CatalogState>(
    'loads products through the get products use case',
    setUp: () => when(() => repository.products()).thenAnswer((_) async => const Right<Failure, List<Product>>([product])),
    build: () => cubit,
    act: (bloc) => bloc.load(),
    expect: () => [isA<CatalogReady>()],
    verify: (_) => verify(() => repository.products()).called(1),
  );

  test('returns the repository failure through the use case', () async {
    when(() => repository.search('absent')).thenAnswer((_) async => const Left<Failure, List<Product>>(DataFailure('Rien trouvé.')));
    final result = await SearchProducts(repository)('absent');
    expect(result.isLeft(), isTrue);
  });
}
