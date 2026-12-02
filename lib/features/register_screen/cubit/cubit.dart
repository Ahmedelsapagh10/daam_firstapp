import 'dart:developer';

import 'package:first_project/features/login_screen/data/model/login_model.dart';
import 'package:first_project/features/register_screen/data/repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import 'state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.repo) : super(InitialRegisterState());
  RegisterRepo repo;
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final passwordController = TextEditingController();

  void register() async {
    emit(RegisterLoadingState());
    try {
      final isValid = formKey.currentState?.validate() ?? false;
      if (isValid) {
        log(ageController.text);
        UserModel user = await repo.register(
          name: nameController.text,
          email: emailController.text,
          phone: phoneController.text,
          password: passwordController.text,
          age: double.tryParse(ageController.text.toString()) ?? 0,
        );
        if (user.code == 201 && user.success == true) {
          emit(RegisterLoadedState(user.message));
        } else {
          emit(RegisterErrorState(user.message));
        }
      }
    } catch (e) {
      emit(RegisterErrorState('Invalid email'));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
