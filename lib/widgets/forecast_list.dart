import 'package:flutter/material.dart';
import '../models/forecast_item.dart';

/// Horizontal scrolling row of forecast cards (one per 3-hour slot),
/// with a clean rounded-card look.
class ForecastList extends StatelessWidget {
  final List<ForecastItem> items;

  const ForecastList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 100,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.4),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Theme.of(context).colorScheme.outline.withOpacity(0.15),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      item.shortDate,
                      style: TextStyle(
                        fontSize: 11,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      item.shortTime,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ],
                ),
                Image.network(
                  item.iconUrl,
                  height: 38,
                  errorBuilder: (_, __, ___) => const Icon(Icons.cloud, size: 38),
                ),
                Text(
                  '${item.temperature.round()}°C',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
