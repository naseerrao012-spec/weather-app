import 'package:flutter/material.dart';

/// Maps OpenWeatherMap's icon codes (e.g. "01d", "10n") to a background
/// gradient and accent color, so the app LOOKS different for sunny,
/// cloudy, rainy, or night weather — like real weather apps do.
///
/// Icon code meaning (first 2 digits): 01=clear, 02/03/04=clouds,
/// 09/10=rain, 11=thunderstorm, 13=snow, 50=mist.
/// The letter at the end (d/n) means day/night.
class WeatherTheme {
  final List<Color> gradient;
  final Color accent;

  const WeatherTheme(this.gradient, this.accent);

  factory WeatherTheme.fromIconCode(String code) {
    final isNight = code.endsWith('n');
    final group = code.length >= 2 ? code.substring(0, 2) : '01';

    switch (group) {
      case '01': // clear sky
        return isNight
            ? const WeatherTheme([Color(0xFF0F2027), Color(0xFF203A43)], Color(0xFF64B5F6))
            : const WeatherTheme([Color(0xFF4FC3F7), Color(0xFF29B6F6)], Color(0xFFFFA726));
      case '02':
      case '03':
      case '04': // clouds
        return isNight
            ? const WeatherTheme([Color(0xFF232526), Color(0xFF414345)], Color(0xFF90A4AE))
            : const WeatherTheme([Color(0xFF90A4AE), Color(0xFF78909C)], Color(0xFFECEFF1));
      case '09':
      case '10': // rain
        return const WeatherTheme([Color(0xFF3A6073), Color(0xFF16222A)], Color(0xFF81D4FA));
      case '11': // thunderstorm
        return const WeatherTheme([Color(0xFF232526), Color(0xFF0F2027)], Color(0xFFFFD54F));
      case '13': // snow
        return const WeatherTheme([Color(0xFFE0EAFC), Color(0xFFCFDEF3)], Color(0xFF546E7A));
      case '50': // mist/fog
        return const WeatherTheme([Color(0xFFBDC3C7), Color(0xFF8CA0AB)], Color(0xFF546E7A));
      default:
        return const WeatherTheme([Color(0xFF4FC3F7), Color(0xFF29B6F6)], Color(0xFFFFA726));
    }
  }
}
