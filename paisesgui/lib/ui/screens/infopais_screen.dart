import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

// Pantalla nueva: Scaffold con AppBar (con flecha de volver automática) y
// barra de navegación inferior que alterna entre dos vistas del país.
class InfoPaisScreen extends StatefulWidget {
  const InfoPaisScreen({super.key, required this.nombrePais});

  final String nombrePais;

  @override
  State<InfoPaisScreen> createState() => _InfoPaisScreenState();
}

class _InfoPaisScreenState extends State<InfoPaisScreen> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);
  // Guardamos el Future en el estado para no repetir la petición
  // cada vez que se cambia de pestaña (setState vuelve a llamar a build)
  late final Future<Pais?> _futurePais;

  // 0 = información general, 1 = información detallada (población y tiempo)
  int _indice = 0;

  @override
  void initState() {
    super.initState();
    _futurePais = _repository.infoPais(widget.nombrePais);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _indice == 0 ? "Información General" : "Población y tiempo",
          style: const TextStyle(fontFamily: 'LeckerliOne', fontSize: 22),
        ),
      ),
      // La información del país llega de la API como un Future
      body: FutureBuilder<Pais?>(
        future: _futurePais,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const MyCircularProgressIndicator();
          }
          if (snapshot.hasError || snapshot.data == null) {
            return const Center(
              child: Text("No se ha podido cargar la información del país"),
            );
          }
          final Pais pais = snapshot.data!;
          return _indice == 0
              ? InfoPaisGeneral(pais: pais)
              : InfoPaisDetalle(pais: pais);
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (int i) => setState(() => _indice = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.info),
            label: "Información general",
          ),
          NavigationDestination(
            icon: Icon(Icons.wb_sunny_outlined),
            selectedIcon: Icon(Icons.wb_sunny),
            label: "Información detallada",
          ),
        ],
      ),
    );
  }
}