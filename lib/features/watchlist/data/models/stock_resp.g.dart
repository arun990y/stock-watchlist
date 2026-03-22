// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockResp _$StockRespFromJson(Map<String, dynamic> json) => StockResp(
  status: json['status'] as String,
  stocks: (json['data'] as List<dynamic>?)
      ?.map((e) => StockModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  errorResponse: json['errorResponse'] == null
      ? null
      : ErrorResponse.fromJson(json['errorResponse'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StockRespToJson(StockResp instance) => <String, dynamic>{
  'status': instance.status,
  'data': instance.stocks,
  'errorResponse': instance.errorResponse,
};
