/// Datos de tarjeta que escribe el residente. Nunca se guardan ni se envían
/// al backend de Edifika: solo se usan para pedir un token a Culqi.
class CardData {
  const CardData({
    required this.number,
    required this.cvv,
    required this.expirationMonth,
    required this.expirationYear,
    required this.email,
  });

  /// Solo dígitos.
  final String number;
  final String cvv;
  final int expirationMonth;

  /// Cuatro dígitos (`2028`).
  final int expirationYear;
  final String email;

  /// Motivo por el que la tarjeta no es válida, o `null`.
  String? validationError(DateTime now) {
    if (number.length < 13 || number.length > 19 || !_luhn(number)) return 'El número de tarjeta no es válido.';
    if (expirationMonth < 1 || expirationMonth > 12) return 'El mes de vencimiento no es válido.';
    final lastValidDay = DateTime(expirationYear, expirationMonth + 1, 0);
    if (lastValidDay.isBefore(DateTime(now.year, now.month, now.day))) return 'La tarjeta está vencida.';
    if (!RegExp(r'^\d{3,4}$').hasMatch(cvv)) return 'El CVV debe tener 3 o 4 dígitos.';
    if (!email.contains('@')) return 'Se necesita un correo válido para el pago.';
    return null;
  }

  static bool _luhn(String digits) {
    var sum = 0;
    var doubleIt = false;
    for (var i = digits.length - 1; i >= 0; i--) {
      final d = int.tryParse(digits[i]);
      if (d == null) return false;
      var value = doubleIt ? d * 2 : d;
      if (value > 9) value -= 9;
      sum += value;
      doubleIt = !doubleIt;
    }
    return sum % 10 == 0;
  }
}

/// Convierte una tarjeta en el `culqiToken` que espera `POST /payments`.
abstract class CardTokenizer {
  /// `true` si no hay llave pública de Culqi y se usa el token simulado.
  bool get isSimulated;

  /// Lanza `ApiException` si Culqi rechaza la tarjeta.
  Future<String> tokenize(CardData card);
}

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
