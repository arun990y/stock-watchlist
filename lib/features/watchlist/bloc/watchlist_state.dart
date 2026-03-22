import 'package:equatable/equatable.dart';

import '../data/models/stock_model.dart';
import '../data/models/watchlist_model.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitialState extends WatchlistState {
  const WatchlistInitialState();
}

class WatchlistLoadingState extends WatchlistState {
  const WatchlistLoadingState();
}

class WatchlistLoadedState extends WatchlistState {
  final List<WatchlistModel> watchlists;
  final List<StockModel> stocks;
  final int selectedIndex;
  final bool isStocksLoading;

  const WatchlistLoadedState({
    required this.watchlists,
    this.stocks = const [],
    this.selectedIndex = 0,
    this.isStocksLoading = false,
  });

  WatchlistModel get selectedWatchlist => watchlists[selectedIndex];

  WatchlistLoadedState copyWith({
    List<WatchlistModel>? watchlists,
    List<StockModel>? stocks,
    int? selectedIndex,
    bool? isStocksLoading,
  }) {
    return WatchlistLoadedState(
      watchlists: watchlists ?? this.watchlists,
      stocks: stocks ?? this.stocks,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isStocksLoading: isStocksLoading ?? this.isStocksLoading,
    );
  }

  @override
  List<Object?> get props => [
    watchlists,
    stocks,
    selectedIndex,
    isStocksLoading,
  ];
}

class WatchlistFailureState extends WatchlistState {
  final String errorMessage;

  const WatchlistFailureState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
