import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_report.dart';
import 'package:sales_management_app/features/sales/domain/repositories/sales_repository.dart';

class GetSalesReport implements UseCase<SalesReport, GetSalesReportParams> {
  final SalesRepository repository;

  GetSalesReport(this.repository);

  @override
  Future<Either<Failure, SalesReport>> call(GetSalesReportParams params) async {
    return await repository.getSalesReport(
      startDate: params.startDate,
      endDate: params.endDate,
    );
  }
}

class GetSalesReportParams extends Equatable {
  final DateTime startDate;
  final DateTime endDate;

  const GetSalesReportParams({
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [startDate, endDate];
}
