import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/customer/domain/entities/customer.dart';
import 'package:sales_management_app/features/customer/domain/usecases/create_customer.dart';
import 'package:sales_management_app/features/customer/domain/usecases/delete_customer.dart';
import 'package:sales_management_app/features/customer/domain/usecases/get_customers.dart';
import 'package:sales_management_app/features/customer/domain/usecases/update_customer.dart';

part 'customer_event.dart';
part 'customer_state.dart';

class CustomerBloc extends Bloc<CustomerEvent, CustomerState> {
  final GetCustomers getCustomers;
  final CreateCustomer createCustomer;
  final UpdateCustomer updateCustomer;
  final DeleteCustomer deleteCustomer;

  CustomerBloc({
    required this.getCustomers,
    required this.createCustomer,
    required this.updateCustomer,
    required this.deleteCustomer,
  }) : super(CustomerInitial()) {
    on<LoadCustomers>(_onLoadCustomers);
    on<CreateCustomerEvent>(_onCreateCustomer);
    on<UpdateCustomerEvent>(_onUpdateCustomer);
    on<DeleteCustomerEvent>(_onDeleteCustomer);
  }

  void _onLoadCustomers(LoadCustomers event, Emitter<CustomerState> emit) async {
    emit(CustomerLoading());
    final failureOrCustomers = await getCustomers(NoParams());
    failureOrCustomers.fold(
      (failure) => emit(CustomerError(_mapFailureToMessage(failure))),
      (customers) => emit(CustomerLoaded(customers)),
    );
  }

  void _onCreateCustomer(CreateCustomerEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoading());
    final failureOrSuccess = await createCustomer(CreateCustomerParams(customer: event.customer));
    failureOrSuccess.fold(
      (failure) => emit(CustomerError(_mapFailureToMessage(failure))),
      (_) {
        emit(const CustomerOperationSuccess('Customer created successfully'));
        add(LoadCustomers());
      },
    );
  }

  void _onUpdateCustomer(UpdateCustomerEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoading());
    final failureOrSuccess = await updateCustomer(UpdateCustomerParams(customer: event.customer));
    failureOrSuccess.fold(
      (failure) => emit(CustomerError(_mapFailureToMessage(failure))),
      (_) {
        emit(const CustomerOperationSuccess('Customer updated successfully'));
        add(LoadCustomers());
      },
    );
  }

  void _onDeleteCustomer(DeleteCustomerEvent event, Emitter<CustomerState> emit) async {
    emit(CustomerLoading());
    final failureOrSuccess = await deleteCustomer(DeleteCustomerParams(id: event.customerId));
    failureOrSuccess.fold(
      (failure) => emit(CustomerError(_mapFailureToMessage(failure))),
      (_) {
        emit(const CustomerOperationSuccess('Customer deleted successfully'));
        add(LoadCustomers());
      },
    );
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
