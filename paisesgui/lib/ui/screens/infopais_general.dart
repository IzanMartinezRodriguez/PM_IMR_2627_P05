import 'package:flutter/material.dart';
import 'package:paisesgui/domain/entities/pais.dart';

// Sin Scaffold: lo pone InfoPaisScreen. Recibe el país ya cargado.
class InfoPaisGeneral extends StatelessWidget {
  const InfoPaisGeneral({super.key, required this.pais});

  final Pais pais;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen con bordes redondeados
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              pais.imagen ?? "",
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 200,
                child: Center(child: Icon(Icons.broken_image, size: 48)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Nombre del país
          Text(pais.nombre, style: textTheme.titleLarge),
          const SizedBox(height: 4),
          // Capital, en pequeño y en gris
          Text(
            "Capital: ${pais.capital ?? ''}",
            style: textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
          ),
          const SizedBox(height: 16),
          // Descripción
          Text(
            // La API devuelve los saltos de línea escapados ("\\n")
            (pais.descripcion ?? "").replaceAll(r"\n", "\n"),
            style: textTheme.bodySmall,
            textAlign: TextAlign.justify,
          ),
        ],
      ),
    );
  }
}