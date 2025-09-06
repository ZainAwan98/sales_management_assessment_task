import 'package:equatable/equatable.dart';

class SalesReport extends Equatable {
  final DateTime startDate;
  final DateTime endDate;
  final double totalRevenue;
  final int totalInvoices;
  final double totalTax;
  final double averageOrderValue;
  final List<DailySales> dailySales;
  final List<ProductSales> topProducts;

  const SalesReport({
    required this.startDate,
    required this.endDate,
    required this.totalRevenue,
    required this.totalInvoices,
    required this.totalTax,
    required this.averageOrderValue,
    required this.dailySales,
    required this.topProducts,
  });

  @override
  List<Object> get props => [
        startDate,
        endDate,
        totalRevenue,
        totalInvoices,
        totalTax,
        averageOrderValue,
        dailySales,
        topProducts,
      ];
}

class DailySales extends Equatable {
  final DateTime date;
  final double amount;

  const DailySales({
    required this.date,
    required this.amount,
  });

  @override
  List<Object> get props => [date, amount];
}

class ProductSales extends Equatable {
  final String productId;
  final String productName;
  final int quantitySold;
  final double revenue;

  const ProductSales({
    required this.productId,
    required this.productName,
    required this.quantitySold,
    required this.revenue,
  });

  @override
  List<Object> get props => [productId, productName, quantitySold, revenue];
}
