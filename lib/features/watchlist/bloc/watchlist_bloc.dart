import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import '../../../../result.dart';
import '../data/models/stock_resp.dart';
import '../data/datasource/watchlist_api.dart';
import '../data/models/watchlist_resp.dart';
import '../data/repositories/watchlist_repository.dart';
import '../data/repositories/watchlist_repository_impl.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final WatchlistRepository _watchlistRepository;

  WatchlistBloc({WatchlistRepository? watchlistRepository})
    : _watchlistRepository =
          watchlistRepository ??
          WatchlistRepositoryImpl(watchlistApi: WatchlistApi(Dio())),
      super(const WatchlistInitialState()) {
    on<WatchlistFetchEvent>(_onWatchlistFetchEvent);
    on<StockFetchEvent>(_onStockFetchEvent);
    on<StocksReorderedEvent>(_onStocksReorderedEvent);
  }

  Future<void> _onWatchlistFetchEvent(
    WatchlistFetchEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoadingState());
    final Result result = await _watchlistRepository.fetchWatchlists();
    if (result is Success<WatchlistResp>) {
      final data = result.data;
      final watchlists = data.watchlists ?? [];
      if (watchlists.isEmpty) {
        emit(const WatchlistFailureState("No watchlist found"));
        return;
      }
      emit(WatchlistLoadedState(watchlists: watchlists));
      add(StockFetchEvent(watchlistId: watchlists.first.id));
      return;
    }
    final fail = result as Fail;
    emit(WatchlistFailureState(fail.errorMessage ?? "Failed"));
  }

  Future<void> _onStockFetchEvent(
    StockFetchEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) {
      return;
    }

    emit(currentState.copyWith(isStocksLoading: true));
    final Result result = await _watchlistRepository.fetchStocks(
      watchlistId: event.watchlistId,
    );

    if (result is Success<StockResp>) {
      emit(
        currentState.copyWith(
          stocks: result.data.stocks ?? [],
          isStocksLoading: false,
        ),
      );
      return;
    }

    emit(currentState.copyWith(stocks: const [], isStocksLoading: false));
  }

  void _onStocksReorderedEvent(
    StocksReorderedEvent event,
    Emitter<WatchlistState> emit,
  ) {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) {
      return;
    }
    emit(currentState.copyWith(stocks: event.stocks));
  }
}
