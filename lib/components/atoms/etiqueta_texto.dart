import 'package:flutter/material.dart';

class EtiquetaTexto extends StatelessWidget {
  final String texto;
  final double tamano;
  final FontWeight peso;

  const EtiquetaTexto({
    super.key,
    required this.texto,
    this.tamano = 16,
    this.peso = FontWeight.normal,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontSize: tamano,
        fontWeight: peso,
      ),
    );
  }
}