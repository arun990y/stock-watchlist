import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/stock_model.dart';
import '../../bloc/watchlist_bloc.dart';
import '../../bloc/watchlist_event.dart';
import '../../bloc/watchlist_state.dart';
import 'edit_watchlist_screen.dart';
import '../widgets/search_widget.dart';
import '../widgets/stock_widget.dart';
import '../widgets/watchlist_header_widget.dart';
import '../widgets/watchlist_widget.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  late final WatchlistBloc _watchlistBloc;

  @override
  void initState() {
    super.initState();
    _watchlistBloc = WatchlistBloc()..add(const WatchlistFetchEvent());
  }

  @override
  void dispose() {
    _watchlistBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _watchlistBloc,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const WatchlistHeaderWidget(
                      title: "SENSEX 18TH SEPT 2026",
                      subTitle1: "1225.55",
                      subTitle2: "144.50 (13.333333)",
                      isProfit: true,
                      prefix: Text("BSE"),
                    ),
                    Container(
                      width: 1.1,
                      height: 53,
                      color: Colors.grey.shade400,
                    ),
                    const WatchlistHeaderWidget(
                      title: "NIFTY BANK",
                      subTitle1: "54172.85",
                      subTitle2: "-14.50 (-03.333333)",
                      isProfit: false,
                      prefix: Icon(Icons.keyboard_arrow_right_rounded),
                      rowAlignment: CrossAxisAlignment.center,
                    ),
                  ],
                ),
              ),
              SearchWidget(),
              Expanded(
                child: BlocBuilder<WatchlistBloc, WatchlistState>(
                  builder: (context, state) {
                    if (state is WatchlistLoadingState ||
                        state is WatchlistInitialState) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is WatchlistFailureState) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            state.errorMessage,
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }

                    final loadedState = state as WatchlistLoadedState;
                    final selectedWatchlist = loadedState.selectedWatchlist;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                width: 1,
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(
                                loadedState.watchlists.length,
                                (index) {
                                  final watchlist =
                                      loadedState.watchlists[index];
                                  final isSelected =
                                      index == loadedState.selectedIndex;
                                  return WatchlistWidget(
                                    isSelected: isSelected,
                                    watchlist: watchlist,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  final reorderedStocks =
                                      await Navigator.of(
                                        context,
                                      ).push<List<StockModel>>(
                                        MaterialPageRoute(
                                          builder: (_) => EditWatchlistScreen(
                                            watchlistName:
                                                selectedWatchlist.name,
                                            stocks: loadedState.stocks,
                                          ),
                                        ),
                                      );
                                  if (!mounted || reorderedStocks == null) {
                                    return;
                                  }
                                  context.read<WatchlistBloc>().add(
                                    StocksReorderedEvent(
                                      stocks: reorderedStocks,
                                    ),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Watchlist order updated successfully",
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEDEDED),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.tune_rounded, size: 22),
                                      SizedBox(width: 8),
                                      Text(
                                        "Sort by",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        Expanded(
                          child: loadedState.isStocksLoading
                              ? const Center(child: CircularProgressIndicator())
                              : ListView.builder(
                                  itemCount: loadedState.stocks.length,
                                  itemBuilder: (context, index) {
                                    final stock = loadedState.stocks[index];
                                    final isPositive = stock.changedPrice >= 0;

                                    return StockWidget(
                                      stock: stock,
                                      isPositive: isPositive,
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
