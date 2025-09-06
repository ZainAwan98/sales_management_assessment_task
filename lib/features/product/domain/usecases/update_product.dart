import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/product/domain/repositories/product_repository.dart';

class UpdateProduct implements UseCase<void, UpdateProductParams> {
  final ProductRepository repository;

  UpdateProduct(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateProductParams params) async {
    return await repository.updateProduct(params.product);
  }
}

class UpdateProductParams extends Equatable {
  final Product product;

  const UpdateProductParams({required this.product});

  @override
  List<Object> get props => [product];
}
