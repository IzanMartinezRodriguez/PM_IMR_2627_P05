import 'package:flutter/material.dart';

// Indicador de progreso circular centrado y con tamaño fijo
class MyCircularProgressIndicator extends StatelessWidget {
  const MyCircularProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 60,
        height: 60,
        child: CircularProgressIndicator(strokeWidth: 6),
      ),
    );
  }
}
