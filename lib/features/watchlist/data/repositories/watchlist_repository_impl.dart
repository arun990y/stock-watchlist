import '../../../../result.dart';
import '../datasource/watchlist_api.dart';
import '../models/stock_resp.dart';
import '../models/watchlist_resp.dart';
import 'watchlist_repository.dart';

enum ApiStatus { success, failure }

ApiStatus checkResponseStatus(String? status) {
  if (status == "success" || status == "SUCCESS") {
    return ApiStatus.success;
  }
  return ApiStatus.failure;
}

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistApi _watchlistApi;
  WatchlistRepositoryImpl({required WatchlistApi watchlistApi})
    : _watchlistApi = watchlistApi;

  @override
  Future<Result<WatchlistResp>> fetchWatchlists() async {
    try {
      final WatchlistResp response = await _watchlistApi.fetchWatchlists();
      switch (checkResponseStatus(response.status)) {
        case ApiStatus.success:
          return Result.success(response);
        case ApiStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.failure(ErrorResponse(e.toString(), []));
    }
  }

  @override
  Future<Result<StockResp>> fetchStocks({required String watchlistId}) async {
    try {
      final StockResp response = await _watchlistApi.fetchStocks(
        watchlistId: watchlistId,
      );
      switch (checkResponseStatus(response.status)) {
        case ApiStatus.success:
          return Result.success(response);
        case ApiStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.failure(ErrorResponse(e.toString(), []));
    }
  }
}
