import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/entities/sales_report.dart';
import 'package:sales_management_app/features/sales/domain/usecases/create_sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/usecases/get_sales_invoices.dart';
import 'package:sales_management_app/features/sales/domain/usecases/get_sales_report.dart';

part 'sales_event.dart';
part 'sales_state.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final GetSalesInvoices getSalesInvoices;
  final CreateSalesInvoice createSalesInvoice;
  final GetSalesReport getSalesReport;

  SalesBloc({
    required this.getSalesInvoices,
    required this.createSalesInvoice,
    required this.getSalesReport,
  }) : super(SalesInitial()) {
    on<LoadSalesInvoices>(_onLoadSalesInvoices);
    on<CreateSalesInvoiceEvent>(_onCreateSalesInvoice);
    on<LoadSalesReport>(_onLoadSalesReport);
    on<LoadSalesData>(_onLoadSalesData);
    on<AddInvoiceItem>(_onAddInvoiceItem);
    on<RemoveInvoiceItem>(_onRemoveInvoiceItem);
    on<UpdateInvoiceItemQuantity>(_onUpdateInvoiceItemQuantity);
    on<SelectCustomer>(_onSelectCustomer);
    on<ClearInvoiceItems>(_onClearInvoiceItems);
  }

  void _onLoadSalesInvoices(LoadSalesInvoices event, Emitter<SalesState> emit) async {
    emit(SalesLoading());
    final failureOrInvoices = await getSalesInvoices(GetSalesInvoicesParams(
      startDate: event.startDate,
      endDate: event.endDate,
      customerId: event.customerId,
    ));
    failureOrInvoices.fold(
      (failure) => emit(SalesError(_mapFailureToMessage(failure))),
      (invoices) => emit(SalesInvoicesLoaded(invoices)),
    );
  }

  void _onCreateSalesInvoice(CreateSalesInvoiceEvent event, Emitter<SalesState> emit) async {
    emit(SalesLoading());
    final failureOrSuccess = await createSalesInvoice(CreateSalesInvoiceParams(invoice: event.invoice));
    failureOrSuccess.fold(
      (failure) => emit(SalesError(_mapFailureToMessage(failure))),
      (_) {
        emit(const SalesOperationSuccess('Sales invoice created successfully'));
        add(LoadSalesInvoices());
      },
    );
  }

  void _onLoadSalesReport(LoadSalesReport event, Emitter<SalesState> emit) async {
    emit(SalesLoading());
    final failureOrReport = await getSalesReport(GetSalesReportParams(
      startDate: event.startDate,
      endDate: event.endDate,
    ));
    failureOrReport.fold(
      (failure) => emit(SalesError(_mapFailureToMessage(failure))),
      (report) => emit(SalesReportLoaded(report)),
    );
  }

  void _onLoadSalesData(LoadSalesData event, Emitter<SalesState> emit) async {
    emit(SalesLoading());
    
    emit(SalesDataLoaded(
      customers: event.customers,
      products: event.products,
      invoiceItems: const [],
      selectedCustomer: null,
      totalAmount: 0.0,
      totalQuantity: 0,
    ));
  }

  void _onAddInvoiceItem(AddInvoiceItem event, Emitter<SalesState> emit) {
    if (state is SalesDataLoaded) {
      final currentState = state as SalesDataLoaded;
      final existingItemIndex = currentState.invoiceItems.indexWhere(
        (item) => item.productId == event.product.id,
      );

      List<InvoiceItem> updatedItems;
      if (existingItemIndex != -1) {
        updatedItems = List.from(currentState.invoiceItems);
        final existingItem = updatedItems[existingItemIndex];
        updatedItems[existingItemIndex] = InvoiceItem(
          productId: existingItem.productId,
          productName: existingItem.productName,
          quantity: existingItem.quantity + event.quantity,
          unitPrice: existingItem.unitPrice,
          totalPrice: (existingItem.quantity + event.quantity) * existingItem.unitPrice,
        );
      } else {
        updatedItems = List.from(currentState.invoiceItems)
          ..add(InvoiceItem(
            productId: event.product.id,
            productName: event.product.name,
            quantity: event.quantity,
            unitPrice: event.product.price,
            totalPrice: event.quantity * event.product.price,
          ));
      }

      final totalAmount = updatedItems.fold<double>(0, (sum, item) => sum + item.totalPrice);
      final totalQuantity = updatedItems.fold<int>(0, (sum, item) => sum + item.quantity);

      emit(SalesDataLoaded(
        customers: currentState.customers,
        products: currentState.products,
        invoiceItems: updatedItems,
        selectedCustomer: currentState.selectedCustomer,
        totalAmount: totalAmount,
        totalQuantity: totalQuantity,
      ));
    }
  }

  void _onRemoveInvoiceItem(RemoveInvoiceItem event, Emitter<SalesState> emit) {
    if (state is SalesDataLoaded) {
      final currentState = state as SalesDataLoaded;
      final updatedItems = currentState.invoiceItems
          .where((item) => item.productId != event.productId)
          .toList();

      final totalAmount = updatedItems.fold<double>(0, (sum, item) => sum + item.totalPrice);
      final totalQuantity = updatedItems.fold<int>(0, (sum, item) => sum + item.quantity);

      emit(SalesDataLoaded(
        customers: currentState.customers,
        products: currentState.products,
        invoiceItems: updatedItems,
        selectedCustomer: currentState.selectedCustomer,
        totalAmount: totalAmount,
        totalQuantity: totalQuantity,
      ));
    }
  }

  void _onUpdateInvoiceItemQuantity(UpdateInvoiceItemQuantity event, Emitter<SalesState> emit) {
    if (state is SalesDataLoaded) {
      final currentState = state as SalesDataLoaded;
      final updatedItems = currentState.invoiceItems.map((item) {
        if (item.productId == event.productId) {
          return InvoiceItem(
            productId: item.productId,
            productName: item.productName,
            quantity: event.quantity,
            unitPrice: item.unitPrice,
            totalPrice: event.quantity * item.unitPrice,
          );
        }
        return item;
      }).toList();

      final totalAmount = updatedItems.fold<double>(0, (sum, item) => sum + item.totalPrice);
      final totalQuantity = updatedItems.fold<int>(0, (sum, item) => sum + item.quantity);

      emit(SalesDataLoaded(
        customers: currentState.customers,
        products: currentState.products,
        invoiceItems: updatedItems,
        selectedCustomer: currentState.selectedCustomer,
        totalAmount: totalAmount,
        totalQuantity: totalQuantity,
      ));
    }
  }

  void _onSelectCustomer(SelectCustomer event, Emitter<SalesState> emit) {
    if (state is SalesDataLoaded) {
      final currentState = state as SalesDataLoaded;
      emit(SalesDataLoaded(
        customers: currentState.customers,
        products: currentState.products,
        invoiceItems: currentState.invoiceItems,
        selectedCustomer: event.customer,
        totalAmount: currentState.totalAmount,
        totalQuantity: currentState.totalQuantity,
      ));
    }
  }

  void _onClearInvoiceItems(ClearInvoiceItems event, Emitter<SalesState> emit) {
    if (state is SalesDataLoaded) {
      final currentState = state as SalesDataLoaded;
      emit(SalesDataLoaded(
        customers: currentState.customers,
        products: currentState.products,
        invoiceItems: const [],
        selectedCustomer: currentState.selectedCustomer,
        totalAmount: 0.0,
        totalQuantity: 0,
      ));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server Failure';
      case CacheFailure:
        return 'Cache Failure';
      default:
        return 'Unexpected Error';
    }
  }
}
