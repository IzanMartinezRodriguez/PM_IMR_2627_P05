import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/continentes_screen.dart';

class LauncherScreen extends StatelessWidget {
  const LauncherScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => ContinentesScreen(),
              ),
            );
          },
          child: const Text("Pantalla Continentes"),
        ),
      ),
    );
  }
}