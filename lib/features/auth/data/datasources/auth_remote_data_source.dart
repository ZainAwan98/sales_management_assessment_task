import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 1000));

    if (email == 'admin@sales.com' && password == 'admin123') {
      return UserModel(
        id: '1',
        name: 'Admin User',
        email: email,
        role: 'admin',
        createdAt: DateTime.now(),
      );
    } else if (email == 'user@sales.com' && password == 'user123') {
      return UserModel(
        id: '2',
        name: 'Regular User',
        email: email,
        role: 'user',
        createdAt: DateTime.now(),
      );
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));

  }
}
