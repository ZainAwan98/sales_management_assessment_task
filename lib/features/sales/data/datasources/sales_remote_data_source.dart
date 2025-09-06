import 'package:sales_management_app/features/sales/data/models/sales_invoice_model.dart';
import 'package:sales_management_app/features/sales/data/models/sales_report_model.dart';

abstract class SalesRemoteDataSource {
  Future<List<SalesInvoiceModel>> getSalesInvoices({
    DateTime? startDate,
    DateTime? endDate,
    String? customerId,
  });
  Future<void> createSalesInvoice(SalesInvoiceModel invoice);
  Future<SalesReportModel> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  });
}

class SalesRemoteDataSourceImpl implements SalesRemoteDataSource {
  static List<SalesInvoiceModel> _invoices = [
    SalesInvoiceModel(
      id: '1',
      invoiceNumber: 'INV-001',
      customerId: '1',
      customerName: 'John Doe',
      items: [
        SalesInvoiceItemModel(
          productId: '1',
          productName: 'Sample Product 1',
          quantity: 2,
          unitPrice: 29.99,
          totalPrice: 59.98,
        ),
      ],
      subtotal: 59.98,
      tax: 5.40,
      total: 65.38,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    SalesInvoiceModel(
      id: '2',
      invoiceNumber: 'INV-002',
      customerId: '2',
      customerName: 'Jane Smith',
      items: [
        SalesInvoiceItemModel(
          productId: '2',
          productName: 'Sample Product 2',
          quantity: 1,
          unitPrice: 49.99,
          totalPrice: 49.99,
        ),
      ],
      subtotal: 49.99,
      tax: 4.50,
      total: 54.49,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  @override
  Future<List<SalesInvoiceModel>> getSalesInvoices({
    DateTime? startDate,
    DateTime? endDate,
    String? customerId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    List<SalesInvoiceModel> filteredInvoices = List.from(_invoices);
    if (startDate != null) {
      filteredInvoices = filteredInvoices
          .where((invoice) => invoice.createdAt.isAfter(startDate.subtract(const Duration(days: 1))))
          .toList();
    }
    
    if (endDate != null) {
      filteredInvoices = filteredInvoices
          .where((invoice) => invoice.createdAt.isBefore(endDate.add(const Duration(days: 1))))
          .toList();
    }
    if (customerId != null && customerId.isNotEmpty) {
      filteredInvoices = filteredInvoices
          .where((invoice) => invoice.customerId == customerId)
          .toList();
    }
    return filteredInvoices;
  }

  @override
  Future<void> createSalesInvoice(SalesInvoiceModel invoice) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _invoices.add(invoice);
  }

  @override
  Future<SalesReportModel> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final filteredInvoices = _invoices.where((invoice) =>
        invoice.createdAt.isAfter(startDate.subtract(const Duration(days: 1))) &&
        invoice.createdAt.isBefore(endDate.add(const Duration(days: 1)))).toList();
    final totalRevenue = filteredInvoices.fold<double>(0, (sum, invoice) => sum + invoice.total);
    final totalInvoices = filteredInvoices.length;
    final totalTax = filteredInvoices.fold<double>(0, (sum, invoice) => sum + invoice.tax);
    final Map<DateTime, double> dailySalesMap = {};
    for (final invoice in filteredInvoices) {
      final date = DateTime(invoice.createdAt.year, invoice.createdAt.month, invoice.createdAt.day);
      dailySalesMap[date] = (dailySalesMap[date] ?? 0) + invoice.total;
    }
    
    final dailySales = dailySalesMap.entries
        .map((entry) => DailySalesModel(date: entry.key, amount: entry.value))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final Map<String, ProductSalesModel> productSalesMap = {};
    for (final invoice in filteredInvoices) {
      for (final item in invoice.items) {
        final existingProduct = productSalesMap[item.productId];
        if (existingProduct != null) {
          productSalesMap[item.productId] = ProductSalesModel(
            productId: item.productId,
            productName: item.productName,
            quantitySold: existingProduct.quantitySold + item.quantity,
            revenue: existingProduct.revenue + item.totalPrice,
          );
        } else {
          productSalesMap[item.productId] = ProductSalesModel(
            productId: item.productId,
            productName: item.productName,
            quantitySold: item.quantity,
            revenue: item.totalPrice,
          );
        }
      }
    }
    
    final topProducts = productSalesMap.values.toList()
      ..sort((a, b) => b.revenue.compareTo(a.revenue));

    
    return SalesReportModel(
      startDate: startDate,
      endDate: endDate,
      totalRevenue: totalRevenue,
      totalInvoices: totalInvoices,
      totalTax: totalTax,
      averageOrderValue: totalInvoices > 0 ? totalRevenue / totalInvoices : 0,
      dailySales: dailySales,
      topProducts: topProducts.take(10).toList(),
    );
  }
}
