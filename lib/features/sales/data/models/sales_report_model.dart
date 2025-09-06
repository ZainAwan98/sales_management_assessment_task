import 'package:sales_management_app/features/sales/domain/entities/sales_report.dart';

class SalesReportModel extends SalesReport {
  const SalesReportModel({
    required super.startDate,
    required super.endDate,
    required super.totalRevenue,
    required super.totalInvoices,
    required super.totalTax,
    required super.averageOrderValue,
    required super.dailySales,
    required super.topProducts,
  });

  factory SalesReportModel.fromJson(Map<String, dynamic> json) {
    return SalesReportModel(
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      totalRevenue: json['totalRevenue'].toDouble(),
      totalInvoices: json['totalInvoices'],
      totalTax: json['totalTax'].toDouble(),
      averageOrderValue: json['averageOrderValue'].toDouble(),
      dailySales: (json['dailySales'] as List)
          .map((item) => DailySalesModel.fromJson(item))
          .toList(),
      topProducts: (json['topProducts'] as List)
          .map((item) => ProductSalesModel.fromJson(item))
          .toList(),
    );
  }
}

class DailySalesModel extends DailySales {
  const DailySalesModel({
    required super.date,
    required super.amount,
  });

  factory DailySalesModel.fromJson(Map<String, dynamic> json) {
    return DailySalesModel(
      date: DateTime.parse(json['date']),
      amount: json['amount'].toDouble(),
    );
  }
}

class ProductSalesModel extends ProductSales {
  const ProductSalesModel({
    required super.productId,
    required super.productName,
    required super.quantitySold,
    required super.revenue,
  });

  factory ProductSalesModel.fromJson(Map<String, dynamic> json) {
    return ProductSalesModel(
      productId: json['productId'],
      productName: json['productName'],
      quantitySold: json['quantitySold'],
      revenue: json['revenue'].toDouble(),
    );
  }
}
