import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/repositories/sales_repository.dart';

class GetSalesInvoices implements UseCase<List<SalesInvoice>, GetSalesInvoicesParams> {
  final SalesRepository repository;

  GetSalesInvoices(this.repository);

  @override
  Future<Either<Failure, List<SalesInvoice>>> call(GetSalesInvoicesParams params) async {
    return await repository.getSalesInvoices(
      startDate: params.startDate,
      endDate: params.endDate,
      customerId: params.customerId,
    );
  }
}

class GetSalesInvoicesParams extends Equatable {
  final DateTime? startDate;
  final DateTime? endDate;
  final String? customerId;

  const GetSalesInvoicesParams({
    this.startDate,
    this.endDate,
    this.customerId,
  });

  @override
  List<Object?> get props => [startDate, endDate, customerId];
}
