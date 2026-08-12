/// Represents ONE entry from the 5-day / 3-hour forecast list.
/// OpenWeatherMap's free "forecast" endpoint returns 40 of these
/// (8 per day x 5 days).
class ForecastItem {
  final DateTime dateTime;
  final double temperature;
  final String iconCode;

  ForecastItem({
    required this.dateTime,
    required this.temperature,
    required this.iconCode,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      dateTime: DateTime.parse(json['dt_txt']),
      temperature: (json['main']?['temp'] as num?)?.toDouble() ?? 0,
      iconCode: json['weather']?[0]?['icon'] ?? '01d',
    );
  }

  String get iconUrl => 'https://openweathermap.org/img/wn/$iconCode.png';

  /// e.g. "08-05"
  String get shortDate =>
      '${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';

  /// e.g. "15:00"
  String get shortTime =>
      '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
}
