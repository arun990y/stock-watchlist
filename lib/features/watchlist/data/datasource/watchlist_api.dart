import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:retrofit/retrofit.dart';

import '../models/stock_resp.dart';
import '../models/watchlist_resp.dart';

part 'watchlist_api.g.dart';

@RestApi(baseUrl: "https://api.example.com")
abstract class WatchlistApi {
  factory WatchlistApi(Dio dio) = _WatchlistApi;

  @GET("watchlist/api/v1/fetchWatchlists")
  Future<WatchlistResp> fetchWatchlists();

  @GET("watchlist/api/v1/fetchStocks")
  Future<StockResp> fetchStocks({@Query("watchlistId") String watchlistId});
}
