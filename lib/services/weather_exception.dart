/// A custom exception so the UI can show a friendly message instead of
/// a raw Dart/HTTP error like "SocketException: Failed host lookup".
class WeatherException implements Exception {
  final String message;
  WeatherException(this.message);

  @override
  String toString() => message;
}
