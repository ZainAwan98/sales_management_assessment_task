import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sales_management_app/core/errors/failures.dart';
import 'package:sales_management_app/core/usecases/usecase.dart';
import 'package:sales_management_app/features/product/domain/entities/product.dart';
import 'package:sales_management_app/features/product/domain/usecases/create_product.dart';
import 'package:sales_management_app/features/product/domain/usecases/delete_product.dart';
import 'package:sales_management_app/features/product/domain/usecases/get_products.dart';
import 'package:sales_management_app/features/product/domain/usecases/update_product.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;
  final CreateProduct createProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  ProductBloc({
    required this.getProducts,
    required this.createProduct,
    required this.updateProduct,
    required this.deleteProduct,
  }) : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<CreateProductEvent>(_onCreateProduct);
    on<UpdateProductEvent>(_onUpdateProduct);
    on<DeleteProductEvent>(_onDeleteProduct);
    on<ProductImageUploaded>(_onProductImageUploaded);
  }

  void _onLoadProducts(LoadProducts event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final failureOrProducts = await getProducts(NoParams());
    failureOrProducts.fold(
      (failure) => emit(ProductError(_mapFailureToMessage(failure))),
      (products) => emit(ProductLoaded(products)),
    );
  }

  void _onCreateProduct(CreateProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final failureOrSuccess = await createProduct(CreateProductParams(product: event.product));
    failureOrSuccess.fold(
      (failure) => emit(ProductError(_mapFailureToMessage(failure))),
      (_) {
        emit(const ProductOperationSuccess('Product created successfully'));
        add(LoadProducts());
      },
    );
  }

  void _onUpdateProduct(UpdateProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final failureOrSuccess = await updateProduct(UpdateProductParams(product: event.product));
    failureOrSuccess.fold(
      (failure) => emit(ProductError(_mapFailureToMessage(failure))),
      (_) {
        emit(const ProductOperationSuccess('Product updated successfully'));
        add(LoadProducts());
      },
    );
  }

  void _onDeleteProduct(DeleteProductEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final failureOrSuccess = await deleteProduct(DeleteProductParams(id: event.productId));
    failureOrSuccess.fold(
      (failure) => emit(ProductError(_mapFailureToMessage(failure))),
      (_) {
        emit(const ProductOperationSuccess('Product deleted successfully'));
        add(LoadProducts());
      },
    );
  }

  void _onProductImageUploaded(ProductImageUploaded event, Emitter<ProductState> emit) {
    emit(ProductImageUploadSuccess(event.imagePath));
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
