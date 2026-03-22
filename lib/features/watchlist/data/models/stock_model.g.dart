// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockModel _$StockModelFromJson(Map<String, dynamic> json) => StockModel(
  id: json['id'] as String,
  watchlistId: json['watchlistId'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String,
  price: (json['price'] as num).toDouble(),
  changedPrice: (json['changedPrice'] as num).toDouble(),
  changePercent: (json['changePercent'] as num).toDouble(),
);

Map<String, dynamic> _$StockModelToJson(StockModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'watchlistId': instance.watchlistId,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'price': instance.price,
      'changedPrice': instance.changedPrice,
      'changePercent': instance.changePercent,
    };
