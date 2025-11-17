import 'package:bookia/features/home/data/models/response/best_seller_response/product.dart';
import 'package:bookia/features/wish_list/data/repo/wishlist_repo.dart';
import 'package:bookia/features/wish_list/presentation/cubit/wishlist_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishlistCubit extends Cubit<WishlistStates> {
  WishlistCubit() : super(WishlistInitialState());
  static WishlistCubit get(context) => BlocProvider.of(context);

  List<Product> products = [];

  getWishlist() async {
    emit(WishlistLoadingState());
    var res = await WishlistRepo.getWishList();
    if (res != null) {
      products = res.data?.data ?? [];
      emit(WishlistSuccessState());
    } else {
      emit(WishlistErrorState());
    }
  }

  removeFromWishlist({required int productId}) async {
    emit(WishlistLoadingState());
    var res = await WishlistRepo.removeFromWishlist(productId: productId);
    if (res != null) {
      products = res.data?.data ?? [];
      emit(WishlistSuccessState());
    } else {
      emit(WishlistErrorState());
    }
  }
}
