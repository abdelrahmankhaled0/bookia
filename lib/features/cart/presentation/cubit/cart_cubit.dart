import 'dart:developer';

import 'package:bookia/features/cart/data/models/response/cart_response/cart_response.dart';
import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_states.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialState());

  CartCubit get(context) => BlocProvider.of(context);

  CartResponse? cartResponse;

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var addressController = TextEditingController();
  var phoneController = TextEditingController();
  var governmentController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  getCart() async {
    emit(CartLoadingState());
    var res = await CartRepo.getCart();
    if (res != null) {
      cartResponse = res;
      emit(CartSuccessState());
    } else {
      emit(CartErrorState());
    }
  }

  removeFromcart({required cartItemId}) async {
    try {
      emit(CartLoadingState());
      var res = await CartRepo.removeFromCart(cartItemId: cartItemId);

      if (res != null) {
        await getCart();
        emit(CartSuccessState());
      } else {
        emit(CartErrorState());
      }
    } on Exception catch (e) {
      log(e.toString());
      emit(CartErrorState());
    }
  }

  upDateCart({required cartItemId, required quantity}) async {
    try {
      var res = await CartRepo.updateCart(
        cartItemId: cartItemId,
        quantity: quantity,
      );
      cartResponse = res;
      if (res?.data != null) {
        cartResponse = res;
        emit(CartSuccessState());
      } else {
        emit(CartErrorState());
      }
    } on Exception catch (e) {
      log(e.toString());
      emit(CartErrorState());
    }
  }

  checkout() async {
    try {
      emit(CheckoutLoadingState());
      var res = await CartRepo.checkout();
      if (res) {
        emit(CheckoutSuccessState());
      } else {
        emit(CartErrorState());
      }
    } on Exception catch (e) {
      log(e.toString());
      emit(CartErrorState());
    }
  }
}
