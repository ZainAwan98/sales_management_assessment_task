import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/features/customer/data/models/customer_model.dart';

abstract class CustomerRemoteDataSource {
  Future<List<CustomerModel>> getCustomers();
  Future<void> createCustomer(CustomerModel customer);
  Future<void> updateCustomer(CustomerModel customer);
  Future<void> deleteCustomer(String id);
}

class CustomerRemoteDataSourceImpl implements CustomerRemoteDataSource {
  static List<CustomerModel> _customers = [
    CustomerModel(
      id: '1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1234567890',
      address: '123 Main St, City, State 12345',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    CustomerModel(
      id: '2',
      name: 'Jane Smith',
      email: 'jane.smith@example.com',
      phone: '+0987654321',
      address: '456 Oak Ave, City, State 67890',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  @override
  Future<List<CustomerModel>> getCustomers() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return List.from(_customers);
  }

  @override
  Future<void> createCustomer(CustomerModel customer) async {
    await Future.delayed(const Duration(milliseconds: 800));

    _customers.add(customer);
  }

  @override
  Future<void> updateCustomer(CustomerModel customer) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final index = _customers.indexWhere((c) => c.id == customer.id);
    if (index != -1) {
      _customers[index] = customer;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteCustomer(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final initialLength = _customers.length;
    _customers.removeWhere((customer) => customer.id == id);

    if (_customers.length < initialLength) {
    } else {
      throw ServerException();
    }
  }
}
