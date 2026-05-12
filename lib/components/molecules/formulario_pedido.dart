import 'package:flutter/material.dart';
import '../atoms/campo_texto.dart';
import '../atoms/selector_simple.dart';
import '../atoms/boton_principal.dart';

class FormularioPedido extends StatelessWidget {
  final TextEditingController clienteController;
  final TextEditingController bolasController;
  final String presentacion;
  final String topping;
  final ValueChanged<String?> onPresentacionChanged;
  final ValueChanged<String?> onToppingChanged;
  final VoidCallback onCalcular;

  const FormularioPedido({
    super.key,
    required this.clienteController,
    required this.bolasController,
    required this.presentacion,
    required this.topping,
    required this.onPresentacionChanged,
    required this.onToppingChanged,
    required this.onCalcular,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CampoTexto(
          controller: clienteController,
          etiqueta: 'Nombre del cliente',
        ),
        const SizedBox(height: 15),

        SelectorSimple(
          valor: presentacion,
          etiqueta: 'Presentación',
          opciones: const ['Cono', 'Vaso', 'Tarrina'],
          onChanged: onPresentacionChanged,
        ),
        const SizedBox(height: 15),

        CampoTexto(
          controller: bolasController,
          etiqueta: 'Número de bolas',
          tipoTeclado: TextInputType.number,
        ),
        const SizedBox(height: 15),

        SelectorSimple(
          valor: topping,
          etiqueta: 'Topping',
          opciones: const ['Chocolate', 'Chispas', 'Ninguno'],
          onChanged: onToppingChanged,
        ),
        const SizedBox(height: 25),

        BotonPrincipal(
          texto: 'Generar nota de venta',
          onPressed: onCalcular,
        ),
      ],
    );
  }
}