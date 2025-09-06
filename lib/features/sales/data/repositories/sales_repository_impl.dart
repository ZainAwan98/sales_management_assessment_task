import 'package:dartz/dartz.dart';
import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/sales/data/datasources/sales_remote_data_source.dart';
import 'package:sales_management_app/features/sales/data/models/sales_invoice_model.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_report.dart';
import 'package:sales_management_app/features/sales/domain/repositories/sales_repository.dart';

class SalesRepositoryImpl implements SalesRepository {
  final SalesRemoteDataSource remoteDataSource;

  SalesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SalesInvoice>>> getSalesInvoices({
    DateTime? startDate,
    DateTime? endDate,
    String? customerId,
  }) async {
    try {
      final invoices = await remoteDataSource.getSalesInvoices(
        startDate: startDate,
        endDate: endDate,
        customerId: customerId,
      );
      return Right(invoices);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> createSalesInvoice(SalesInvoice invoice) async {
    try {
      final invoiceModel = SalesInvoiceModel(
        id: invoice.id,
        invoiceNumber: invoice.invoiceNumber,
        customerId: invoice.customerId,
        customerName: invoice.customerName,
        items: invoice.items.map((item) => SalesInvoiceItemModel(
          productId: item.productId,
          productName: item.productName,
          quantity: item.quantity,
          unitPrice: item.unitPrice,
          totalPrice: item.totalPrice,
        )).toList(),
        subtotal: invoice.subtotal,
        tax: invoice.tax,
        total: invoice.total,
        createdAt: invoice.createdAt,
      );
      await remoteDataSource.createSalesInvoice(invoiceModel);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, SalesReport>> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final report = await remoteDataSource.getSalesReport(
        startDate: startDate,
        endDate: endDate,
      );
      return Right(report);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
