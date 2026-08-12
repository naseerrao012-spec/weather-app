import 'package:flutter/material.dart';
import '../models/current_weather.dart';
import '../models/forecast_item.dart';
import '../services/location_service.dart';
import '../services/weather_service.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/forecast_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();
  final TextEditingController _searchController = TextEditingController();

  CurrentWeather? _currentWeather;
  List<ForecastItem> _forecast = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchCurrentLocationWeather();
  }

  Future<void> _fetchCurrentLocationWeather() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final pos = await _locationService.getCurrentPosition();
      final weather = await _weatherService.getWeatherByCoordinates(
        pos.latitude,
        pos.longitude,
      );
      final forecast = await _weatherService.getForecastByCoordinates(
        pos.latitude,
        pos.longitude,
      );

      setState(() {
        _currentWeather = weather;
        _forecast = forecast;
        _searchController.text = weather.cityName;
        _isLoading = false;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('GPS Warning: ${e.toString()}'),
            backgroundColor: Colors.orange,
          ),
        );
      }
      _fetchCityWeather('Islamabad');
    }
  }

  Future<void> _fetchCityWeather(String city) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final weather = await _weatherService.getWeatherByCity(city);
      final forecast = await _weatherService.getForecastByCity(city);

      setState(() {
        _currentWeather = weather;
        _forecast = forecast;
        _searchController.text = weather.cityName;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2365ED),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Weather Forecast',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location, color: Colors.white),
            onPressed: _fetchCurrentLocationWeather,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search city...',
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    suffixIcon: TextButton(
                      onPressed: () {
                        if (_searchController.text.trim().isNotEmpty) {
                          _fetchCityWeather(_searchController.text.trim());
                        }
                      },
                      child: const Text('Search'),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onSubmitted: (value) {
                    if (value.trim().isNotEmpty) {
                      _fetchCityWeather(value.trim());
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: _isLoading
                    ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
                    : _errorMessage != null
                    ? Center(
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.white),
                  ),
                )
                    : SingleChildScrollView(
                  child: Column(
                    children: [
                      if (_currentWeather != null)
                        CurrentWeatherCard(weather: _currentWeather!),
                      const SizedBox(height: 20),
                      if (_forecast.isNotEmpty)
                        ForecastList(items: _forecast),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}