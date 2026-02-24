import 'package:intl/intl.dart';

/// Utilidades para formateo de datos
class Formatters {
  /// Formatea una fecha
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Formatea una fecha con hora
  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  /// Formatea un número como moneda (EcoCoins)
  static String formatEcoCoins(double amount) {
    return '${amount.toStringAsFixed(0)} EcoCoins';
  }

  /// Formatea un peso en kilogramos
  static String formatWeight(double kg) {
    if (kg >= 1000) {
      return '${(kg / 1000).toStringAsFixed(2)} ton';
    }
    return '${kg.toStringAsFixed(2)} kg';
  }

  /// Formatea un número de teléfono
  static String formatPhone(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (cleaned.length == 10) {
      return '${cleaned.substring(0, 3)}-${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    }
    return phone;
  }
}
