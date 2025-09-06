part of 'sales_bloc.dart';

abstract class SalesEvent extends Equatable {
  const SalesEvent();

  @override
  List<Object?> get props => [];
}

class LoadSalesInvoices extends SalesEvent {
  final DateTime? startDate;
  final DateTime? endDate;
  final String? customerId;

  const LoadSalesInvoices({
    this.startDate,
    this.endDate,
    this.customerId,
  });

  @override
  List<Object?> get props => [startDate, endDate, customerId];
}

class CreateSalesInvoiceEvent extends SalesEvent {
  final SalesInvoice invoice;

  const CreateSalesInvoiceEvent({required this.invoice});

  @override
  List<Object> get props => [invoice];
}

class LoadSalesReport extends SalesEvent {
  final DateTime startDate;
  final DateTime endDate;

  const LoadSalesReport({
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [startDate, endDate];
}

class LoadSalesData extends SalesEvent {
  final List<Customer> customers;
  final List<Product> products;

  const LoadSalesData({
    required this.customers,
    required this.products,
  });

  @override
  List<Object> get props => [customers, products];
}

class AddInvoiceItem extends SalesEvent {
  final Product product;
  final int quantity;

  const AddInvoiceItem({
    required this.product,
    required this.quantity,
  });

  @override
  List<Object> get props => [product, quantity];
}

class RemoveInvoiceItem extends SalesEvent {
  final String productId;

  const RemoveInvoiceItem({required this.productId});

  @override
  List<Object> get props => [productId];
}

class UpdateInvoiceItemQuantity extends SalesEvent {
  final String productId;
  final int quantity;

  const UpdateInvoiceItemQuantity({
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object> get props => [productId, quantity];
}

class SelectCustomer extends SalesEvent {
  final Customer customer;

  const SelectCustomer({required this.customer});

  @override
  List<Object> get props => [customer];
}

class ClearInvoiceItems extends SalesEvent {}

class InvoiceItem extends Equatable {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  const InvoiceItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  @override
  List<Object> get props => [productId, productName, quantity, unitPrice, totalPrice];
}
