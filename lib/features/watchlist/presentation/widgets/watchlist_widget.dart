import 'package:flutter/material.dart';

import '../../data/models/watchlist_model.dart';

class WatchlistWidget extends StatelessWidget {
  const WatchlistWidget({
    super.key,
    required this.isSelected,
    required this.watchlist,
  });

  final bool isSelected;
  final WatchlistModel watchlist;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.only(bottom: 8),
      decoration: isSelected
          ? const BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 2,
                  color: Colors.black,
                ),
              ),
            )
          : null,
      child: Text(
        watchlist.name,
        style: TextStyle(
          fontSize: 16,
          fontWeight: isSelected
              ? FontWeight.w700
              : FontWeight.w500,
          color: isSelected
              ? Colors.black
              : Colors.grey.shade500,
        ),
      ),
    );
  }
}
