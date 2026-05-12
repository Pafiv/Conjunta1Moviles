import 'package:flutter/material.dart';
import '../../models/pedido_helado_modelo.dart';
import '../atoms/etiqueta_texto.dart';

class BloqueNotaVenta extends StatelessWidget {
  final PedidoHeladoModelo pedido;

  const BloqueNotaVenta({
    super.key,
    required this.pedido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: EtiquetaTexto(
                texto: 'NOTA DE VENTA',
                tamano: 22,
                peso: FontWeight.bold,
              ),
            ),
            const Divider(),

            EtiquetaTexto(texto: 'Cliente: ${pedido.cliente}'),
            EtiquetaTexto(texto: 'Presentación: ${pedido.presentacion}'),
            EtiquetaTexto(texto: 'Número de bolas: ${pedido.bolas}'),
            EtiquetaTexto(texto: 'Topping: ${pedido.topping}'),

            const Divider(),

            EtiquetaTexto(
              texto: 'Subtotal: \$${pedido.subtotal.toStringAsFixed(2)}',
            ),
            EtiquetaTexto(
              texto: 'IVA 15%: \$${pedido.iva.toStringAsFixed(2)}',
            ),
            EtiquetaTexto(
              texto: 'Total a pagar: \$${pedido.total.toStringAsFixed(2)}',
              tamano: 20,
              peso: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}