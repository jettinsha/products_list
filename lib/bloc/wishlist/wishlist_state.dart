import 'package:equatable/equatable.dart';

abstract class WishlistState extends Equatable {
  const WishlistState();

  @override
  List<Object> get props => [];
}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistLoaded extends WishlistState {
  final List<dynamic> wishlistItems;
  const WishlistLoaded(this.wishlistItems);

  @override
  List<Object> get props => [wishlistItems];
}

class WishlistError extends WishlistState {
  final String error;
  const WishlistError(this.error);

  @override
  List<Object> get props => [error];
}
