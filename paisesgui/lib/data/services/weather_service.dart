import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

/*
  Servicio para obtener el tiempo actual desde la API de OpenMeteo
  https://open-meteo.com/en/docs
*/
class WeatherService {
  static const String _urlBase = "https://api.open-meteo.com/v1/forecast";

  // Devuelve el JSON "current_weather" con la temperatura, velocidad
  // y dirección del viento y el código del tiempo (weathercode)
  static Future<dynamic> obtenerClima({
    required double longitud,
    required double latitud,
  }) async {
    final Uri url = Uri.parse(
      "$_urlBase?latitude=$latitud&longitude=$longitud&current_weather=true",
    );

    final http.Response data = await http.get(url);

    if (data.statusCode == HttpStatus.ok) {
      final bodyJSON = jsonDecode(utf8.decode(data.bodyBytes));
      return bodyJSON["current_weather"];
    }
    throw Exception("Error ${data.statusCode} al obtener el tiempo");
  }
}
