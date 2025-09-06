import 'package:dartz/dartz.dart';
import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sales_management_app/features/auth/domain/entities/user.dart';
import 'package:sales_management_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final user = await remoteDataSource.login(email, password);
      return Right(user);
    } on ServerException {
      return const Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } on ServerException {
      return const Left(ServerFailure());
    }
  }
}
