import 'package:get_it/get_it.dart';
import 'package:sales_management_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sales_management_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sales_management_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:sales_management_app/features/auth/domain/usecases/login.dart';
import 'package:sales_management_app/features/auth/domain/usecases/logout.dart';
import 'package:sales_management_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sales_management_app/features/customer/data/datasources/customer_remote_data_source.dart';
import 'package:sales_management_app/features/customer/data/repositories/customer_repository_impl.dart';
import 'package:sales_management_app/features/customer/domain/repositories/customer_repository.dart';
import 'package:sales_management_app/features/customer/domain/usecases/create_customer.dart';
import 'package:sales_management_app/features/customer/domain/usecases/delete_customer.dart';
import 'package:sales_management_app/features/customer/domain/usecases/get_customers.dart';
import 'package:sales_management_app/features/customer/domain/usecases/update_customer.dart';
import 'package:sales_management_app/features/customer/presentation/bloc/customer_bloc.dart';
import 'package:sales_management_app/features/product/data/datasources/product_remote_data_source.dart';
import 'package:sales_management_app/features/product/data/repositories/product_repository_impl.dart';
import 'package:sales_management_app/features/product/domain/repositories/product_repository.dart';
import 'package:sales_management_app/features/product/domain/usecases/create_product.dart';
import 'package:sales_management_app/features/product/domain/usecases/delete_product.dart';
import 'package:sales_management_app/features/product/domain/usecases/get_products.dart';
import 'package:sales_management_app/features/product/domain/usecases/update_product.dart';
import 'package:sales_management_app/features/product/presentation/bloc/product_bloc.dart';
import 'package:sales_management_app/features/sales/data/datasources/sales_remote_data_source.dart';
import 'package:sales_management_app/features/sales/data/repositories/sales_repository_impl.dart';
import 'package:sales_management_app/features/sales/domain/repositories/sales_repository.dart';
import 'package:sales_management_app/features/sales/domain/usecases/create_sales_invoice.dart';
import 'package:sales_management_app/features/sales/domain/usecases/get_sales_invoices.dart';
import 'package:sales_management_app/features/sales/domain/usecases/get_sales_report.dart';
import 'package:sales_management_app/features/sales/presentation/bloc/sales_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => AuthBloc(login: sl(), logout: sl()));

  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Logout(sl()));

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  sl.registerFactory(() => ProductBloc(
        getProducts: sl(),
        createProduct: sl(),
        updateProduct: sl(),
        deleteProduct: sl(),
      ));

  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => CreateProduct(sl()));
  sl.registerLazySingleton(() => UpdateProduct(sl()));
  sl.registerLazySingleton(() => DeleteProduct(sl()));

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(),
  );

  sl.registerFactory(() => CustomerBloc(
        getCustomers: sl(),
        createCustomer: sl(),
        updateCustomer: sl(),
        deleteCustomer: sl(),
      ));

  sl.registerLazySingleton(() => GetCustomers(sl()));
  sl.registerLazySingleton(() => CreateCustomer(sl()));
  sl.registerLazySingleton(() => UpdateCustomer(sl()));
  sl.registerLazySingleton(() => DeleteCustomer(sl()));

  sl.registerLazySingleton<CustomerRepository>(
    () => CustomerRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<CustomerRemoteDataSource>(
    () => CustomerRemoteDataSourceImpl(),
  );

  sl.registerFactory(() => SalesBloc(
        getSalesInvoices: sl(),
        createSalesInvoice: sl(),
        getSalesReport: sl(),
      ));

  sl.registerLazySingleton(() => GetSalesInvoices(sl()));
  sl.registerLazySingleton(() => CreateSalesInvoice(sl()));
  sl.registerLazySingleton(() => GetSalesReport(sl()));

  sl.registerLazySingleton<SalesRepository>(
    () => SalesRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<SalesRemoteDataSource>(
    () => SalesRemoteDataSourceImpl(),
  );
}
