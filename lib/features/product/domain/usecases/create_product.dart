import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/product/domain/repositories/product_repository.dart';

class CreateProduct implements UseCase<void, CreateProductParams> {
  final ProductRepository repository;

  CreateProduct(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateProductParams params) async {
    return await repository.createProduct(params.product);
  }
}

class CreateProductParams extends Equatable {
  final Product product;

  const CreateProductParams({required this.product});

  @override
  List<Object> get props => [product];
}
