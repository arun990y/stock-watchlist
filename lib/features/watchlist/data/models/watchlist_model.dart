import 'package:json_annotation/json_annotation.dart';

part 'watchlist_model.g.dart';

@JsonSerializable()
class WatchlistModel {
  @JsonKey(name: "id")
  final String id;
  @JsonKey(name: "name")
  final String name;
  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  WatchlistModel({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  factory WatchlistModel.fromJson(Map<String, dynamic> json) =>
      _$WatchlistModelFromJson(json);

  Map<String, dynamic> toJson() => _$WatchlistModelToJson(this);
}
