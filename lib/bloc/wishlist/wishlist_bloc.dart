import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_service.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final ApiService apiService = ApiService();
  
  WishlistBloc() : super(WishlistInitial()) {
    on<LoadWishlistEvent>(_onLoadWishlist);
    on<ToggleWishlistEvent>(_onToggleWishlist);
  }

  void _onLoadWishlist(LoadWishlistEvent event, Emitter<WishlistState> emit) async {
    emit(WishlistLoading());
    try {
      final wishlist = await apiService.getWishlist();
      emit(WishlistLoaded(wishlist));
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }

  void _onToggleWishlist(ToggleWishlistEvent event, Emitter<WishlistState> emit) async {
    try {
      await apiService.addRemoveWishlist(event.productId);
      add(LoadWishlistEvent());
    } catch (e) {
      emit(WishlistError(e.toString()));
    }
  }
}

