import 'package:flutter/material.dart';
import '../models/current_weather.dart';
import 'weather_metric.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentWeather weather;

  const CurrentWeatherCard({super.key, required this.weather});

  Widget _getWeatherIcon(String iconCode) {
    if (iconCode.startsWith('01')) {
      return const Icon(
        Icons.wb_sunny_rounded,
        color: Colors.amberAccent,
        size: 75,
      );
    } else if (iconCode.startsWith('02') ||
        iconCode.startsWith('03') ||
        iconCode.startsWith('04')) {
      return const Icon(
        Icons.cloud_rounded,
        color: Colors.white,
        size: 75,
      );
    } else if (iconCode.startsWith('09') || iconCode.startsWith('10')) {
      return const Icon(
        Icons.water_drop_rounded,
        color: Colors.lightBlueAccent,
        size: 75,
      );
    } else if (iconCode.startsWith('11')) {
      return const Icon(
        Icons.flash_on_rounded,
        color: Colors.amber,
        size: 75,
      );
    } else if (iconCode.startsWith('13')) {
      return const Icon(
        Icons.ac_unit_rounded,
        color: Colors.cyanAccent,
        size: 75,
      );
    } else {
      return const Icon(
        Icons.wb_cloudy_rounded,
        color: Colors.white,
        size: 75,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2C4352),
            Color(0xFF192A34),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, color: Colors.grey, size: 20),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    '${weather.cityName}, ${weather.country}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _getWeatherIcon(weather.iconCode),
            const SizedBox(height: 10),

            Text(
              '${weather.temperature.round()}°C',
              style: const TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.0,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              weather.description.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  WeatherMetric(
                    icon: Icons.water_drop,
                    label: 'Humidity',
                    value: '${weather.humidity}%',
                    explanation:
                    'Humidity is how much moisture is in the air.',
                  ),
                  Container(width: 1, height: 40, color: Colors.white24),
                  WeatherMetric(
                    icon: Icons.air,
                    label: 'Wind Speed',
                    value: '${weather.windSpeed} m/s',
                    explanation:
                    'Wind speed is how fast the air is moving.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}