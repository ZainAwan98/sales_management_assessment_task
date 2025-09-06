import 'package:dartz/dartz.dart';
import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/features/product/data/datasources/product_remote_data_source.dart';
import 'package:sales_management_app/features/product/data/models/product_model.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return Right(products);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> createProduct(Product product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        stockQuantity: product.stockQuantity,
        category: product.category,
        brand: product.brand,
        imagePath: product.imagePath,
        createdAt: product.createdAt,
        updatedAt: product.updatedAt,
      );
      await remoteDataSource.createProduct(productModel);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateProduct(Product product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        stockQuantity: product.stockQuantity,
        category: product.category,
        brand: product.brand,
        imagePath: product.imagePath,
        createdAt: product.createdAt,
        updatedAt: product.updatedAt,
      );
      await remoteDataSource.updateProduct(productModel);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
