class LoginRequestModel {
  final String? username;
  final String? password;

  LoginRequestModel({this.username, this.password});

  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      username: json['username'] as String?,
      password: json['password'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {"username": username, "password": password};
  }
}
