import 'package:equatable/equatable.dart';

import '../data/models/stock_model.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class WatchlistFetchEvent extends WatchlistEvent {
  const WatchlistFetchEvent();
}

class StockFetchEvent extends WatchlistEvent {
  final String watchlistId;

  const StockFetchEvent({required this.watchlistId});

  @override
  List<Object?> get props => [watchlistId];
}

class StocksReorderedEvent extends WatchlistEvent {
  final List<StockModel> stocks;

  const StocksReorderedEvent({required this.stocks});

  @override
  List<Object?> get props => [stocks];
}
