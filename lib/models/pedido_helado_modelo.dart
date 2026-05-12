class PedidoHeladoModelo {
  String cliente;
  String presentacion;
  int bolas;
  String topping;
  double subtotal;
  double iva;
  double total;

  PedidoHeladoModelo({
    required this.cliente,
    required this.presentacion,
    required this.bolas,
    required this.topping,
    required this.subtotal,
    required this.iva,
    required this.total,
  });
}