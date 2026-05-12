import 'package:flutter/material.dart';
import '../controllers/helado_controlador.dart';
import '../components/molecules/formulario_pedido.dart';
class VistaHeladeria extends StatefulWidget {
  const VistaHeladeria({super.key});

  @override
  State<VistaHeladeria> createState() => _VistaHeladeriaState();
}

class _VistaHeladeriaState extends State<VistaHeladeria> {
  final TextEditingController clienteController = TextEditingController();
  final TextEditingController bolasController = TextEditingController();

  final HeladoControlador controlador = HeladoControlador();

  String presentacion = 'Cono';
  String topping = 'Ninguno';

  void generarNota() {
    String? error = controlador.validarCampos(
      clienteController.text,
      bolasController.text,
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    final pedido = controlador.calcularPedido(
      cliente: clienteController.text,
      presentacion: presentacion,
      bolas: int.parse(bolasController.text),
      topping: topping,
    );

    Navigator.pushNamed(
      context,
      '/notaVentaHelado',
      arguments: pedido,
    );
  }

  @override
  void dispose() {
    clienteController.dispose();
    bolasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Heladería'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: FormularioPedido(
          clienteController: clienteController,
          bolasController: bolasController,
          presentacion: presentacion,
          topping: topping,
          onPresentacionChanged: (value) {
            setState(() {
              presentacion = value!;
            });
          },
          onToppingChanged: (value) {
            setState(() {
              topping = value!;
            });
          },
          onCalcular: generarNota,
        ),
      ),
    );
  }
}