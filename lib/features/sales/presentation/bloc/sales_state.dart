part of 'sales_bloc.dart';

abstract class SalesState extends Equatable {
  const SalesState();

  @override
  List<Object?> get props => [];
}

class SalesInitial extends SalesState {}

class SalesLoading extends SalesState {}

class SalesInvoicesLoaded extends SalesState {
  final List<SalesInvoice> invoices;

  const SalesInvoicesLoaded(this.invoices);

  @override
  List<Object> get props => [invoices];
}

class SalesReportLoaded extends SalesState {
  final SalesReport report;

  const SalesReportLoaded(this.report);

  @override
  List<Object> get props => [report];
}

class SalesDataLoaded extends SalesState {
  final List<Customer> customers;
  final List<Product> products;
  final List<InvoiceItem> invoiceItems;
  final Customer? selectedCustomer;
  final double totalAmount;
  final int totalQuantity;

  const SalesDataLoaded({
    required this.customers,
    required this.products,
    required this.invoiceItems,
    this.selectedCustomer,
    required this.totalAmount,
    required this.totalQuantity,
  });

  @override
  List<Object?> get props => [
        customers,
        products,
        invoiceItems,
        selectedCustomer,
        totalAmount,
        totalQuantity,
      ];
}

class SalesError extends SalesState {
  final String message;

  const SalesError(this.message);

  @override
  List<Object> get props => [message];
}

class SalesOperationSuccess extends SalesState {
  final String message;

  const SalesOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}
