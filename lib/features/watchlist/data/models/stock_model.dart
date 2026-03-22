import 'package:json_annotation/json_annotation.dart';

part 'stock_model.g.dart';

@JsonSerializable()
class StockModel {
  @JsonKey(name: "id")
  final String id;
  @JsonKey(name: "watchlistId")
  final String watchlistId;
  @JsonKey(name: "title")
  final String title;
  @JsonKey(name: "subtitle")
  final String subtitle;
  @JsonKey(name: "price")
  final double price;
  @JsonKey(name: "changedPrice")
  final double changedPrice;
  @JsonKey(name: "changePercent")
  final double changePercent;

  StockModel({
    required this.id,
    required this.watchlistId,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.changedPrice,
    required this.changePercent,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) =>
      _$StockModelFromJson(json);
  Map<String, dynamic> toJson() => _$StockModelToJson(this);
}
