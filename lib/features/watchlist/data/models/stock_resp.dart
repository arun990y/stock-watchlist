import 'package:json_annotation/json_annotation.dart';

import 'stock_model.dart';
import 'watchlist_resp.dart';

part 'stock_resp.g.dart';

@JsonSerializable()
class StockResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<StockModel>? stocks;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  StockResp({required this.status, this.stocks, this.errorResponse});

  factory StockResp.fromJson(Map<String, dynamic> json) =>
      _$StockRespFromJson(json);

  Map<String, dynamic> toJson() => _$StockRespToJson(this);
}
