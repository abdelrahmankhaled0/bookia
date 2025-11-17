import 'links.dart';
import 'meta.dart';
import 'product.dart';

class Data {
  List<AllProduct>? allproducts;
  Meta? meta;
  Links? links;

  Data({this.allproducts, this.meta, this.links});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    allproducts: (json['products'] as List<dynamic>?)
        ?.map((e) => AllProduct.fromJson(e as Map<String, dynamic>))
        .toList(),
    meta: json['meta'] == null
        ? null
        : Meta.fromJson(json['meta'] as Map<String, dynamic>),
    links: json['links'] == null
        ? null
        : Links.fromJson(json['links'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'products': allproducts?.map((e) => e.toJson()).toList(),
    'meta': meta?.toJson(),
    'links': links?.toJson(),
  };
}
