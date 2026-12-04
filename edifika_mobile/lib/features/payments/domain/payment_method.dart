/// Métodos que acepta el microservicio Payment.
enum PaymentMethod {
  /// Cobro inmediato con tarjeta (Culqi).
  culqi('CULQI'),

  /// Voucher de depósito: queda en revisión hasta que la administración lo valide.
  voucher('VOUCHER'),

  /// Transferencia bancaria: queda en revisión.
  transfer('TRANSFER');

  const PaymentMethod(this.apiValue);

  final String apiValue;
}
