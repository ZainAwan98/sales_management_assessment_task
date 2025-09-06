import 'package:equatable/equatable.dart';

class SalesInvoice extends Equatable {
  final String id;
  final String invoiceNumber;
  final String customerId;
  final String customerName;
  final List<SalesInvoiceItem> items;
  final double subtotal;
  final double tax;
  final double total;
  final DateTime createdAt;

  const SalesInvoice({
    required this.id,
    required this.invoiceNumber,
    required this.customerId,
    required this.customerName,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.createdAt,
  });

  @override
  List<Object> get props => [
        id,
        invoiceNumber,
        customerId,
        customerName,
        items,
        subtotal,
        tax,
        total,
        createdAt,
      ];
}

class SalesInvoiceItem extends Equatable {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  const SalesInvoiceItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  @override
  List<Object> get props => [
        productId,
        productName,
        quantity,
        unitPrice,
        totalPrice,
      ];
}
