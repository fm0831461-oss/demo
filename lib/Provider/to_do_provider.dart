import 'package:demo/Models/to_do_model.dart';
import 'package:demo/Services/to_do_services.dart';
import 'package:flutter/material.dart';

class ToDoProvider extends ChangeNotifier {
  ToDoModel? model;
  Future<void> get() async {
    final res = await ToDoServices.get();
    notifyListeners();
  }

  Future<void> add({required String newTxt}) async {
    final res = await ToDoServices.add(newTxt: newTxt);
    await get();
  }

  Future<void> update({required String upTxt, required int id}) async {
    final res = await ToDoServices.update(upTxt: upTxt, id: id);
    await get();
  }

  Future<void> delete({required int id}) async {
    final res = await ToDoServices.delete(id: id);
    await get();
  }
}
