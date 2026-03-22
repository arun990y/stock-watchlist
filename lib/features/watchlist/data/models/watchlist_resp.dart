import 'package:json_annotation/json_annotation.dart';

import 'watchlist_model.dart';

part 'watchlist_resp.g.dart';

@JsonSerializable()
class WatchlistResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<WatchlistModel>? watchlists;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  WatchlistResp({required this.status, this.watchlists, this.errorResponse});

  factory WatchlistResp.fromJson(Map<String, dynamic> json) =>
      _$WatchlistRespFromJson(json);

  Map<String, dynamic> toJson() => _$WatchlistRespToJson(this);
}

@JsonSerializable()
class ErrorResponse {
  @JsonKey(name: "code")
  final String code;

  @JsonKey(name: "messages")
  final List<String> messages;

  ErrorResponse(this.code, this.messages);

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
}
