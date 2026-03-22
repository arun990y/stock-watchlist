import '../../../../result.dart';
import '../models/stock_resp.dart';
import '../models/watchlist_resp.dart';

abstract class WatchlistRepository {
  Future<Result<WatchlistResp>> fetchWatchlists();

  Future<Result<StockResp>> fetchStocks({required String watchlistId});
}
