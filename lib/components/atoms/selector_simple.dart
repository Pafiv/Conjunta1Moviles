import 'package:flutter/material.dart';

class SelectorSimple extends StatelessWidget {
  final String valor;
  final List<String> opciones;
  final String etiqueta;
  final ValueChanged<String?> onChanged;

  const SelectorSimple({
    super.key,
    required this.valor,
    required this.opciones,
    required this.etiqueta,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valor,
      decoration: InputDecoration(
        labelText: etiqueta,
        border: const OutlineInputBorder(),
      ),
      items: opciones.map((opcion) {
        return DropdownMenuItem(
          value: opcion,
          child: Text(opcion),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}