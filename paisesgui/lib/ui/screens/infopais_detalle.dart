import 'package:flutter/material.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';

// Sin Scaffold: lo pone InfoPaisScreen. Recibe el país ya cargado.
class InfoPaisDetalle extends StatelessWidget {
  const InfoPaisDetalle({super.key, required this.pais});

  final Pais pais;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Información del tiempo (sol, temperatura y viento)
          // (las coordenadas salen de la información detallada del país)
          MyWeatherInfo(latitude: pais.latitud, longitude: pais.longitud),
          const SizedBox(height: 24),
          // Datos tabulados: etiqueta y valor en filas alineadas
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 100),
              child: Column(
                // Alineamos las filas a la izquierda (por defecto se centran)
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _fila(context, "Población:", pais.poblacion ?? ""),
                  _fila(context, "Latitud:", "${pais.latitud}"),
                  _fila(context, "Longitud:", "${pais.longitud}"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Una fila de la tabla: Row con etiqueta de ancho fijo y valor
  Widget _fila(BuildContext context, String etiqueta, String valor) {
    final estilo = Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 100,
            child: Text(etiqueta, style: estilo, textAlign: TextAlign.left),
          ),
          Text(valor, style: estilo),
        ],
      ),
    );
  }
}