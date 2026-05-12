import 'package:flutter/material.dart';
import '../models/pedido_helado_modelo.dart';
import '../components/molecules/bloque_nota_venta.dart';

class VistaNotaVentaHelado extends StatelessWidget {
  const VistaNotaVentaHelado({super.key});

  @override
  Widget build(BuildContext context) {
    final pedido = ModalRoute.of(context)!.settings.arguments
        as PedidoHeladoModelo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de venta'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BloqueNotaVenta(pedido: pedido),
      ),
    );
  }
}