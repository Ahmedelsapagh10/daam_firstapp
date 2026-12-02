import 'package:dio/dio.dart';
import 'package:first_project/core/api/end_points.dart';
import 'package:first_project/core/localstorage/local_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DeleteAccountWebservices {
  late Dio dio;

  DeleteAccountWebservices() {
    // final token = LocalStorage().getToken();
    BaseOptions baseOptions = BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
      // headers: {"Authorization": "Bearer $token"},
    );
    dio = Dio(baseOptions);
    dio.interceptors.add(PrettyDioLogger(requestBody: true));
  }

  Future<dynamic> deleteAccount() async {
    final token = await LocalStorage().getToken();

    final response = await dio.delete(
      '/delete-account',
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return response.data;
  }
}
