import '../models/pedido_helado_modelo.dart';

class HeladoControlador {
  String? validarCampos(String cliente, String bolasTexto) {
    if (cliente.trim().isEmpty || bolasTexto.trim().isEmpty) {
      return 'Todos los campos son obligatorios';
    }

    int? bolas = int.tryParse(bolasTexto);

    if (bolas == null || bolas <= 0) {
      return 'El número de bolas debe ser mayor a cero';
    }

    return null;
  }

  double precioPresentacion(String presentacion) {
    switch (presentacion) {
      case 'Cono':
        return 1.50;
      case 'Vaso':
        return 2.00;
      case 'Tarrina':
        return 2.50;
      default:
        return 0.0;
    }
  }

  double precioTopping(String topping) {
    switch (topping) {
      case 'Chocolate':
        return 0.50;
      case 'Chispas':
        return 0.35;
      case 'Ninguno':
        return 0.0;
      default:
        return 0.0;
    }
  }

  PedidoHeladoModelo calcularPedido({
    required String cliente,
    required String presentacion,
    required int bolas,
    required String topping,
  }) {
    double base = precioPresentacion(presentacion);
    double valorBolas = bolas * 0.75;
    double valorTopping = precioTopping(topping);

    double subtotal = base + valorBolas + valorTopping;
    double iva = subtotal * 0.15;
    double total = subtotal + iva;

    return PedidoHeladoModelo(
      cliente: cliente,
      presentacion: presentacion,
      bolas: bolas,
      topping: topping,
      subtotal: subtotal,
      iva: iva,
      total: total,
    );
  }
}