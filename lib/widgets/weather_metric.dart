import 'package:flutter/material.dart';

/// A small "icon + label + value" column that ALSO explains, in plain
/// language, what the metric means when you tap the info icon.
/// This is here specifically so someone who doesn't know what
/// "humidity" or "wind speed" means can just tap and read a one-line
/// explanation, instead of having to look it up elsewhere.
class WeatherMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String explanation;
  final Color color;

  const WeatherMetric({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.explanation,
    this.color = Colors.white,
  });

  void _showExplanation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: Text(explanation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _showExplanation(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(color: color.withOpacity(0.85), fontSize: 12),
                ),
                const SizedBox(width: 2),
                Icon(Icons.info_outline, size: 12, color: color.withOpacity(0.6)),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
