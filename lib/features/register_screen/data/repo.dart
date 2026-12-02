import 'dart:developer';

import 'package:first_project/features/login_screen/data/model/login_model.dart';
import 'package:first_project/features/register_screen/data/web_service.dart';

class RegisterRepo {
  RegisterWebServices api;
  RegisterRepo(this.api);

  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required double age,
  }) async {
    log(age.toString());
    final data = await api.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
      age: age,
    );

    return UserModel.fromJson(data);
  }
}
