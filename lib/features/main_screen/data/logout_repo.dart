import 'package:first_project/features/main_screen/data/logout_webservices.dart';

import 'logout_model.dart';

class DeleteAccountRepo {
  final DeleteAccountWebservices api;

  DeleteAccountRepo(this.api);

  Future<DeleteAccountModel> deleteAccount() async {
    final data = await api.deleteAccount();

    return DeleteAccountModel.fromJson(data);
  }
}
