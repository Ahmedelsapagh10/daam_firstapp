class DeleteAccountModel {
  bool? success;
  int? code;
  String? message;

  DeleteAccountModel({this.success, this.code, this.message});

  factory DeleteAccountModel.fromJson(Map<String, dynamic> json) =>
      DeleteAccountModel(
        success: json["success"],
        code: json["code"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "code": code,
    "message": message,
  };
}
