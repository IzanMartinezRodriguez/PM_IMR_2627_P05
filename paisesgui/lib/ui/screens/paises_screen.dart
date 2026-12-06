import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_screen.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class PaisesScreen extends StatelessWidget {
  // Recibimos el nombre del continente del que queremos ver los países
  PaisesScreen({super.key, required this.continente});

  final String continente;

  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Texto en la AppBar con el continente que estamos mostrando
      appBar: AppBar(
        // Flecha de volver automática + título con la tipografía del tema
        title: Text(
          "Países de $continente",
          style: const TextStyle(fontFamily: 'LeckerliOne', fontSize: 22),
        ),
      ),
      // Los países del continente llegan de la API como un Future
      body: FutureBuilder<List<Pais>>(
        future: _repository.getPaises(continente),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const MyCircularProgressIndicator();
          }
          if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No se han podido cargar los países"),
            );
          }
          return _creaListaPaises(context, snapshot.data!);
        },
      ),
    );
  }

  Widget _creaListaPaises(BuildContext context, List<Pais> paises) {
    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (context, index) {
        final pais = paises[index];
        return PaisCard(
          imagen: pais.imagen ?? "",
          nombre: pais.nombre,
          // Al pulsar el país navegamos a su pantalla de información
          onTap: () {
            Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) =>
                    InfoPaisScreen(nombrePais: pais.nombre),
              ),
            );
          },
        );
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  const PaisCard({
    super.key,
    required this.imagen,
    required this.nombre,
    required this.onTap,
  });

  final String imagen;
  final String nombre;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Image.network(
            imagen,
            height: 130,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return const SizedBox(
                height: 130,
                child: Center(child: CircularProgressIndicator()),
              );
            },
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 130,
              child: Center(child: Icon(Icons.broken_image, size: 48)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              nombre,
              // Nombre pequeño abajo a la izquierda, en blanco y con sombra
              style: const TextStyle(
                fontFamily: 'LeckerliOne',
                fontSize: 18,
                color: Colors.white,
                shadows: [Shadow(blurRadius: 4, color: Colors.black87)],
              ),
            ),
          ),
          // Capa transparente con InkWell por encima de la imagen:
          // así se ve el efecto de onda y detectamos el toque en toda la tarjeta
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(onTap: onTap),
            ),
          ),
        ],
      ),
    );
  }
}