// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watchlist_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WatchlistResp _$WatchlistRespFromJson(Map<String, dynamic> json) =>
    WatchlistResp(
      status: json['status'] as String,
      watchlists: (json['data'] as List<dynamic>?)
          ?.map((e) => WatchlistModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$WatchlistRespToJson(WatchlistResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.watchlists,
      'errorResponse': instance.errorResponse,
    };

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    ErrorResponse(
      json['code'] as String,
      (json['messages'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) =>
    <String, dynamic>{'code': instance.code, 'messages': instance.messages};
