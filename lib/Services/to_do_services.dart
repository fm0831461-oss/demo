import 'package:demo/Models/to_do_model.dart';
import 'package:dio/dio.dart';

class ToDoServices {
  static Dio dio = Dio();
  static Future<ToDoModel> get() async {
    try {
      Response response = await dio.get(
        "https://mytodoapi.runasp.net/api/TodoItems/",
      );
      return ToDoModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error${other.toString()}");
    }
  }

  static Future<void> add({required String newTxt}) async {
    try {
      await dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems/",
        data: {"title": newTxt},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> update({required String upTxt, required int id}) async {
    try {
      await dio.put(
        "https://mytodoapi.runasp.net/api/TodoItems/$id",
        data: {"title": upTxt},
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }

  static Future<void> delete({required int id}) async {
    try {
      await dio.delete("https://mytodoapi.runasp.net/api/TodoItems/$id");
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("other error ${other.toString()}");
    }
  }
}
