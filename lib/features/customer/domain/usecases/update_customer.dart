import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';
import 'package:sales_management_app/features/customer/domain/repositories/customer_repository.dart';

class UpdateCustomer implements UseCase<void, UpdateCustomerParams> {
  final CustomerRepository repository;

  UpdateCustomer(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateCustomerParams params) async {
    return await repository.updateCustomer(params.customer);
  }
}

class UpdateCustomerParams extends Equatable {
  final Customer customer;

  const UpdateCustomerParams({required this.customer});

  @override
  List<Object> get props => [customer];
}
