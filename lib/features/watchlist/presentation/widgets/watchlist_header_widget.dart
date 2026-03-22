import 'package:flutter/material.dart';

class WatchlistHeaderWidget extends StatelessWidget {
  final String title;
  final String subTitle1;
  final String subTitle2;
  final bool isProfit;
  final Widget prefix;
  final CrossAxisAlignment rowAlignment;
  const WatchlistHeaderWidget({
    super.key,
    required this.title,
    required this.subTitle1,
    required this.subTitle2,
    required this.isProfit,
    required this.prefix,
    this.rowAlignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: rowAlignment,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                SizedBox(
                  width: 150,
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: 150,
                  child: Row(
                    children: [
                      Text(subTitle1),
                      SizedBox(width: 5),
                      SizedBox(
                        width: 87,
                        child: Text(
                          subTitle2,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            color: isProfit ? Colors.green : Colors.red,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(width: 12),
        prefix,
      ],
    );
  }
}
