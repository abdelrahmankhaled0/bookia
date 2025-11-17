import 'dart:developer';

import 'package:bookia/core/services/api/api_endpoints.dart';
import 'package:bookia/core/services/api/dio_provider.dart';
import 'package:bookia/core/services/local/shared_pref.dart';
import 'package:bookia/features/cart/data/models/response/cart_response/cart_response.dart';

class CartRepo {
  static Future<CartResponse?> addToCart({required int productId}) async {
    try {
      var res = await DioProvider.post(
        endPoint: ApiEndPoints.addTocart,
        headers: {"Authorization": "Bearer ${SharedPref.getToken()}"},
        data: {"product_id": productId},
      );
      if (res.statusCode == 201) {
        return CartResponse.fromJson(res.data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<CartResponse?> getCart() async {
    var res = await DioProvider.get(
      endPoint: ApiEndPoints.getcart,
      headers: {"Authorization": "Bearer ${SharedPref.getToken()}"},
    );
    if (res.statusCode == 200) {
      return CartResponse.fromJson(res.data);
    } else {
      return null;
    }
  }

  static Future<CartResponse?> removeFromCart({required int cartItemId}) async {
    var res = await DioProvider.post(
      endPoint: ApiEndPoints.removeFromcart,
      headers: {"Authorization": "Bearer ${SharedPref.getToken()}"},
      data: {"cart_item_id": cartItemId},
    );
    if (res.statusCode == 200) {
      return CartResponse.fromJson(res.data);
    } else {
      return null;
    }
  }

  static Future<CartResponse?> updateCart({
    required int cartItemId,
    required int quantity,
  }) async {
    var res = await DioProvider.post(
      endPoint: ApiEndPoints.updatecart,
      headers: {"Authorization": "Bearer ${SharedPref.getToken()}"},
      data: {"cart_item_id": cartItemId, "quantity": quantity},
    );
    if (res.statusCode == 201) {
      return CartResponse.fromJson(res.data);
    } else {
      return null;
    }
  }

  static Future<bool> checkout() async {
    var res = await DioProvider.get(
      endPoint: ApiEndPoints.checkout,
      headers: {"Authorization": "Bearer ${SharedPref.getToken()}"},
    );
    if (res.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
