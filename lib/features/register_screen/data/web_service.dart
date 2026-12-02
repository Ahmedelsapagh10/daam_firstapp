import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../core/api/end_points.dart';

class RegisterWebServices {
  late Dio dio;
  RegisterWebServices() {
    BaseOptions baseOptions = BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
    );

    dio = Dio(baseOptions);
    dio.interceptors.add(PrettyDioLogger(requestBody: true));
  }

  Future<dynamic> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required double age,
  }) async {
    log("age ${age.toString()}");

    log("newAge ${age.toInt()}");

    final response = await dio.post(
      '/register',
      data: {
        "name": name,
        "email": email,
        "phone": phone,
        "age": age.toInt(),
        "password": password,
      },
      options: Options(
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    log(response.statusMessage ?? '');
    log(response.statusCode.toString());
    return response.data;
  }
}
