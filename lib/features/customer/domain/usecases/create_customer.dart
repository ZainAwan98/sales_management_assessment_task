import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';
import 'package:sales_management_app/features/customer/domain/repositories/customer_repository.dart';

class CreateCustomer implements UseCase<void, CreateCustomerParams> {
  final CustomerRepository repository;

  CreateCustomer(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateCustomerParams params) async {
    return await repository.createCustomer(params.customer);
  }
}

class CreateCustomerParams extends Equatable {
  final Customer customer;

  const CreateCustomerParams({required this.customer});

  @override
  List<Object> get props => [customer];
}
