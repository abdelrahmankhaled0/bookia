class AuthParams {
  AuthParams({this.name, this.email, this.password, this.passwordConfirmation});

  final String? name;
  final String? email;
  final String? password;
  final String? passwordConfirmation;

  factory AuthParams.fromJson(Map<String, dynamic> json) {
    return AuthParams(
      name: json["name"] as String,
      email: json["email"] as String,
      password: json["password"] as String,
      passwordConfirmation: json["password_confirmation"] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "password": password,
    "password_confirmation": passwordConfirmation,
  };
}
