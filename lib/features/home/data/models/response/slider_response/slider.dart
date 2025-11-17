class SlidelModel {
  String? image;

  SlidelModel({this.image});

  factory SlidelModel.fromJson(Map<String, dynamic> json) =>
      SlidelModel(image: json['image'] as String?);

  Map<String, dynamic> toJson() => {'image': image};
}
