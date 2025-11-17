import 'dart:developer';
import 'package:bookia/core/services/api/api_endpoints.dart';
import 'package:bookia/core/services/api/dio_provider.dart';
import 'package:bookia/core/services/local/shared_pref.dart';
import 'package:bookia/features/auth/data/models/request/auth_params.dart';
import 'package:bookia/features/auth/data/models/response/auth_response.dart';
import 'package:dio/dio.dart';

class AuthRepo {
  static Future<AuthResponse?> register(AuthParams params) async {
    try {
      var res = await DioProvider.post(
        endPoint: ApiEndPoints.register,
        data: params.toJson(),
      );

      if (res.statusCode == 201) {
        var data = AuthResponse.fromJson(res.data);
        return data;
      } else {
        log("Register error [${res.statusCode}]: ${res.data}");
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

  static Future<AuthResponse?> login(AuthParams params) async {
    try {
      var res = await DioProvider.post(
        endPoint: ApiEndPoints.login,
        data: params.toJson(),
      );
      if (res.statusCode == 200) {
        var data = AuthResponse.fromJson(res.data);
        SharedPref.saveToken(data.data?.token);
        log("///////////////////////${data.data?.token}/////////////////////");
        return data;
      } else {
        log("Login error [${res.statusCode}]: ${res.data}");
        return null;
      }
    } catch (e) {
      log("Unexpected error: $e");
      return null;
    }
  }
}
