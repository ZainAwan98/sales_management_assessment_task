import 'package:dartz/dartz.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_report.dart';

abstract class SalesRepository {
  Future<Either<Failure, List<SalesInvoice>>> getSalesInvoices({
    DateTime? startDate,
    DateTime? endDate,
    String? customerId,
  });
  Future<Either<Failure, void>> createSalesInvoice(SalesInvoice invoice);
  Future<Either<Failure, SalesReport>> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  });
}
