import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ApiService apiService = ApiService();

  ProductBloc() : super(ProductInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<SearchProductsEvent>(_onSearchProducts);
  }

  void _onLoadProducts(
      LoadProductsEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      final products = await apiService.getProducts();
      final banners = await apiService.getBanners();
      emit(ProductLoaded(products, banners));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  void _onSearchProducts(
      SearchProductsEvent event, Emitter<ProductState> emit) async {
    try {
      final results = await apiService.searchProducts(event.query);
      emit(ProductSearchResults(results));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
