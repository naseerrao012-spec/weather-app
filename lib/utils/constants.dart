/// App-wide constants.
///
/// Keeping the API key and base URLs here (instead of scattered inside
/// widgets) makes the app easier to maintain — if OpenWeatherMap changes
/// its URL, or you rotate your API key, you only change it in ONE place.
class AppConstants {
  AppConstants._(); // prevents creating instances of this class

  // TODO: Replace with your own key from https://openweathermap.org/api
  static const String apiKey = '525069cb1df07763a1b53ee80ebd4c3f';

  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geoUrl = 'https://api.openweathermap.org/geo/1.0';

  static const String currentWeatherEndpoint = '$baseUrl/weather';
  static const String forecastEndpoint = '$baseUrl/forecast';
  static const String reverseGeocodeEndpoint = '$geoUrl/reverse';

  static const String iconUrl = 'https://openweathermap.org/img/wn';

  // Default city shown when the app first opens.
  static const String defaultCity = 'London';
}
