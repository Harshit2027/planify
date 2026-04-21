// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  price: json['price'] as num?,
  rating: json['rating'] as num?,
  thumbnail: json['thumbnail'] as String?,
  isFavorite: json['isFavorite'] as bool?,
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'rating': instance.rating,
      'thumbnail': instance.thumbnail,
      'isFavorite': instance.isFavorite,
    };
