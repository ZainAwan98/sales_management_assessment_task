import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/repositories/sales_repository.dart';

class CreateSalesInvoice implements UseCase<void, CreateSalesInvoiceParams> {
  final SalesRepository repository;

  CreateSalesInvoice(this.repository);

  @override
  Future<Either<Failure, void>> call(CreateSalesInvoiceParams params) async {
    return await repository.createSalesInvoice(params.invoice);
  }
}

class CreateSalesInvoiceParams extends Equatable {
  final SalesInvoice invoice;

  const CreateSalesInvoiceParams({required this.invoice});

  @override
  List<Object> get props => [invoice];
}
