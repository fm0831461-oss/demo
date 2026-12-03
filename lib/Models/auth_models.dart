class AuthModels {
  final String message;
  final bool status;
  final String? data;

  AuthModels({required this.message, required this.status, required this.data});
  factory AuthModels.fromJson(Map<String, dynamic> json) {
    return AuthModels(
      message: json["message"],
      status: json["status"],
      data: json["data"]?["token"],
    );
  }
}
