import 'dart:developer';

import 'package:bookia/core/services/api/api_endpoints.dart';
import 'package:bookia/core/services/api/dio_provider.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/all_products_response.dart';
import 'package:bookia/features/home/data/models/response/best_seller_response/best_seller_response.dart';
import 'package:dio/dio.dart';

import 'package:bookia/features/home/data/models/response/slider_response/slider_response.dart';

class HomeRepo {
  static Future<SliderResponse?> getSlider() async {
    try {
      var res = await DioProvider.get(endPoint: ApiEndPoints.getSlider);
      if (res.statusCode == 200) {
        var data = SliderResponse.fromJson(res.data);

        return data;
      } else {
        return null;
      }
    } on DioException catch (e) {
      if (e.response != null) {
        log("DioException: ${e.response?.statusCode} => ${e.response?.data}");
      } else {
        log("DioException: ${e.message}");
      }
      return null;
    } catch (e) {
      log("Unexpected error: $e");
      return null;
    }
  }

  static Future<BestSellerResponse?> getBestSeller() async {
    try {
      var res = await DioProvider.get(
        endPoint: ApiEndPoints.productsBestseller,
      );
      if (res.statusCode == 200) {
        return BestSellerResponse.fromJson(res.data);
      } else {
        return null;
      }
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<AllProductsResponse?> getAllProducts() async {
    try {
      var res = await DioProvider.get(endPoint: ApiEndPoints.getAllProducts);
      if (res.statusCode == 200) {
        return AllProductsResponse.fromJson(res.data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }
}
