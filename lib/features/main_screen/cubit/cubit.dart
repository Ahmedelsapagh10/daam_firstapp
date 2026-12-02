import 'package:first_project/features/main_screen/data/logout_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../home_screen/presentation/screen/home_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../splash/splash_screen.dart';
import 'state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit(this.repo) : super(MainInitial());
  DeleteAccountRepo repo;

  int currentIndex = 0;
  List<Widget> screens = [HomeScreen(), ProfileScreen()];

  void onChangeCurrentIndex(int index) {
    currentIndex = index;
    emit(ChangeCurrentIndexState());
  }

  void onTapToNavProfile(int index, BuildContext context) {
    Navigator.pop(context);
    currentIndex = index;
    emit(OnTapToNavProfileState());
  }

  void logout(BuildContext context) async {
    final pref = SharedPreferencesAsync();
    await pref.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => SplashScreen()),
    );
  }

  void deleteAccount(BuildContext context) async {
    emit(LoadingDeleteAccuntState());

    try {
      final data = await repo.deleteAccount();

      if (data.success == true) {
        emit(SuccessDeleteAccuntState());
        final pref = SharedPreferencesAsync();
        await pref.clear();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SplashScreen()),
        );
      } else {
        emit(ErrorDeleteAccuntState());
      }
    } catch (e) {
      emit(ErrorDeleteAccuntState());
    }
  }
}
