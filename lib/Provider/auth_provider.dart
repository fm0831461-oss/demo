import 'package:demo/Models/auth_models.dart';
import 'package:demo/Services/auth_services.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModels? model;
  Future<bool> login({required String email, required String password}) async {
    final res = await AuthServices.login(email: email, password: password);
    model = res;
    return res.status;
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    final res = await AuthServices.signUp(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
    model = res;
    return res.status;
  }
}
