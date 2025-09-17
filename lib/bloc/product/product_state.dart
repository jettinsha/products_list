import 'package:equatable/equatable.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<dynamic> products;
  final List<dynamic> banners;
  const ProductLoaded(this.products, this.banners);

  @override
  List<Object> get props => [products, banners];
}

class ProductError extends ProductState {
  final String error;
  const ProductError(this.error);

  @override
  List<Object> get props => [error];
}

class ProductSearchResults extends ProductState {
  final List<dynamic> searchResults;
  const ProductSearchResults(this.searchResults);

  @override
  List<Object> get props => [searchResults];
}
