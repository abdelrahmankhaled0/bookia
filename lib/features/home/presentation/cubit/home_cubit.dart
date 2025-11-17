import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/all_products_response.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/best_seller_response.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/product.dart';
import 'package:bookia/features/home/data/models/response/slider_response/slider.dart';
import 'package:bookia/features/home/data/models/response/slider_response/slider_response.dart';
import 'package:bookia/features/home/data/repo/home_repo.dart';
import 'package:bookia/features/home/presentation/cubit/home_states.dart';
import 'package:bookia/features/wish_list/data/repo/wishlist_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);

  List<Product> products = [];
  List<SlidelModel> sliders = [];
  List<AllProduct> allproducts = [];

  getHomeData() async {
    emit(HomeLoadingState());
    try {
      var result = await Future.wait([
        HomeRepo.getSlider(),
        HomeRepo.getBestSeller(),
        HomeRepo.getAllProducts(),
      ]);
      var slidersRes = result[0] as SliderResponse?;
      var bestSellersRes = result[1] as BestSellerResponse?;
      var allProducts = result[2] as AllProductsResponse?;

      if (slidersRes != null || bestSellersRes != null || allProducts != null) {
        sliders = slidersRes?.data?.sliders ?? [];
        products = bestSellersRes?.data?.products ?? [];
        allproducts = allProducts?.data?.allproducts ?? [];
        emit(HomeSuccessState());
      } else {
        emit(HomeErrorState());
      }
    } on Exception catch (_) {
      emit(HomeErrorState());
    }
  }

  addToWishlist({required int productId}) async {
    emit(HomeLoadingState());
    var res = await WishlistRepo.addToWishlist(productId: productId);
    if (res != null) {
      emit(HomeSuccessState());
    } else {
      emit(HomeErrorState());
    }
  }

  addToCart({required int productId}) async {
    emit(CartLoadingState());
    var res = await CartRepo.addToCart(productId: productId);
    if (res != null) {
      emit(CartSuccessState());
    } else {
      emit(CartErrorState());
    }
  }
}
