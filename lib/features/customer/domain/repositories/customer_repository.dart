import 'package:dartz/dartz.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';

abstract class CustomerRepository {
  Future<Either<Failure, List<Customer>>> getCustomers();
  Future<Either<Failure, void>> createCustomer(Customer customer);
  Future<Either<Failure, void>> updateCustomer(Customer customer);
  Future<Either<Failure, void>> deleteCustomer(String id);
}
