import 'package:paisesgui/data/services/weather_service.dart';

// Repositorio del tiempo: capa de abstracción sobre WeatherService
class RepositoryWeather {
  static Future<dynamic> obtenerClima({
    required double longitud,
    required double latitud,
  }) async {
    return WeatherService.obtenerClima(longitud: longitud, latitud: latitud);
  }
}
