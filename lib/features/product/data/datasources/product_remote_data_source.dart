import 'package:sales_management_app/core/errors/exceptions.dart';
import 'package:sales_management_app/features/product/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<void> createProduct(ProductModel product);
  Future<void> updateProduct(ProductModel product);
  Future<void> deleteProduct(String id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  static List<ProductModel> _products = [
    ProductModel(
      id: '1',
      name: 'Sample Product 1',
      description: 'This is a sample product for testing',
      price: 29.99,
      stockQuantity: 100,
      category: 'Electronics',
      brand: 'SampleBrand',
      imagePath: null,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    ProductModel(
      id: '2',
      name: 'Sample Product 2',
      description: 'Another sample product',
      price: 49.99,
      stockQuantity: 50,
      category: 'Clothing',
      brand: 'FashionBrand',
      imagePath: null,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  @override
  Future<List<ProductModel>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return List.from(_products);
  }

  @override
  Future<void> createProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 800));

    _products.add(product);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    } else {
      throw ServerException();
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final initialLength = _products.length;
    _products.removeWhere((product) => product.id == id);

    if (_products.length < initialLength) {
    } else {
      throw ServerException();
    }
  }
}
