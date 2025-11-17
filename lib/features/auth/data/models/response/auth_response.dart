class AuthResponse {
  AuthResponse({this.data, this.message, this.error, this.status});

  final Data? data;
  final String? message;
  final List<dynamic>? error;
  final int? status;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      message: json["message"]?.toString(),
      error: json["error"] == null
          ? []
          : List<dynamic>.from(json["error"].map((x) => x)),
      status: json["status"] is int
          ? json["status"]
          : int.tryParse(json["sta tus"].toString()),
    );
  }
  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
    "message": message,
    "error": error ?? [],
    "status": status,
  };
}

class Data {
  Data({this.user, this.token});

  final User? user;
  final String? token;

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      token: json["token"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {"user": user?.toJson(), "token": token};
}

class User {
  User({
    this.id,
    this.name,
    this.email,
    this.address,
    this.city,
    this.phone,
    this.emailVerified,
    this.image,
  });

  final int? id;
  final String? name;
  final String? email;
  final dynamic address;
  final dynamic city;
  final dynamic phone;
  final bool? emailVerified;
  final String? image;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"] is int ? json["id"] : int.tryParse(json["id"].toString()),
      name: json["name"]?.toString(),
      email: json["email"]?.toString(),
      address: json["address"],
      city: json["city"],
      phone: json["phone"],
      emailVerified: json["email_verified"] is bool
          ? json["email_verified"]
          : (json["email_verified"].toString() == "true"),
      image: json["image"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "address": address,
    "city": city,
    "phone": phone,
    "email_verified": emailVerified,
    "image": image,
  };
}
