import 'package:demo/Models/auth_models.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModels> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      AuthModels model = AuthModels.fromJson(response.data);
      if (model.status) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setString("token", model.data!);
      }
      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<AuthModels> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );
      AuthModels model = AuthModels.fromJson(response.data);
      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }
}
