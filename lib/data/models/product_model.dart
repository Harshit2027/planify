import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel extends Equatable {
  const ProductModel({this.id, this.title, this.description, this.price, this.rating, this.thumbnail, this.isFavorite});

  final int? id;
  final String? title;
  final String? description;
  final num? price;
  final num? rating;
  final String? thumbnail;
  final bool? isFavorite;

  ProductModel copyWith({int? id, String? title, String? description, num? price, num? rating, String? thumbnail, bool? isFavorite}) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      thumbnail: thumbnail ?? this.thumbnail,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  @override
  List<Object?> get props => [id, title, description, price, rating, thumbnail, isFavorite];
}
