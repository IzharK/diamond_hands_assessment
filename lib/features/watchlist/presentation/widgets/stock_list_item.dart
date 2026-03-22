import 'package:flutter/material.dart';

import '../../domain/entities/stock.dart';

class StockListItem extends StatelessWidget {
  const StockListItem({super.key, required this.stock});

  final Stock stock;

  @override
  Widget build(BuildContext context) {
    final isPositive = stock.isPositive;
    final priceColor = isPositive
        ? const Color(0xFF1DB954)
        : const Color(0xFFE53935);

    final changeText = isPositive
        ? '+${stock.priceChange.toStringAsFixed(2)} (${stock.percentChange.toStringAsFixed(2)}%)'
        : '${stock.priceChange.toStringAsFixed(2)} (${stock.percentChange.toStringAsFixed(2)}%)';

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stock.name,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF999999),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatPrice(stock.currentPrice),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: priceColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  changeText,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    final formatted = price.toStringAsFixed(2);

    final parts = formatted.split('.');
    final intPart = parts[0];
    final decPart = parts[1];
    final buffer = StringBuffer();
    int count = 0;
    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write(',');
      buffer.write(intPart[i]);
      count++;
    }
    return '${buffer.toString().split('').reversed.join()}.$decPart';
  }
}
