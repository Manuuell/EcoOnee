import 'package:equatable/equatable.dart';

/// Clase base para representar errores en la aplicación
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Error de servidor
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Error de red
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Error de autenticación
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

/// Error de validación
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// Error de datos no encontrados
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

/// Error genérico
class GenericFailure extends Failure {
  const GenericFailure(super.message);
}


