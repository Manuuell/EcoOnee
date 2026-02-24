import 'dart:convert';
import 'package:http/http.dart' as http;
import '../errors/exceptions.dart';
import '../config/app_constants.dart';

/// Cliente HTTP base para comunicación con la API
/// 
/// Por ahora es un stub que se puede conectar a una API real más adelante.
class HttpClient {
  final String baseUrl;
  final Map<String, String> defaultHeaders;

  HttpClient({
    String? baseUrl,
    Map<String, String>? defaultHeaders,
  })  : baseUrl = baseUrl ?? AppConstants.baseUrl,
        defaultHeaders = defaultHeaders ?? {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        };

  /// Realiza una petición GET
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final uri = _buildUri(endpoint, queryParameters);
      final response = await http
          .get(
            uri,
            headers: {...defaultHeaders, ...?headers},
          )
          .timeout(AppConstants.apiTimeout);

      return _handleResponse(response);
    } on http.ClientException {
      throw const NetworkException('Error de conexión');
    } catch (e) {
      if (e is AppException) rethrow;
      throw GenericException('Error inesperado: ${e.toString()}');
    }
  }

  /// Realiza una petición POST
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http
          .post(
            uri,
            headers: {...defaultHeaders, ...?headers},
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(AppConstants.apiTimeout);

      return _handleResponse(response);
    } on http.ClientException {
      throw const NetworkException('Error de conexión');
    } catch (e) {
      if (e is AppException) rethrow;
      throw GenericException('Error inesperado: ${e.toString()}');
    }
  }

  /// Realiza una petición PUT
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http
          .put(
            uri,
            headers: {...defaultHeaders, ...?headers},
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(AppConstants.apiTimeout);

      return _handleResponse(response);
    } on http.ClientException {
      throw const NetworkException('Error de conexión');
    } catch (e) {
      if (e is AppException) rethrow;
      throw GenericException('Error inesperado: ${e.toString()}');
    }
  }

  /// Realiza una petición DELETE
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http
          .delete(
            uri,
            headers: {...defaultHeaders, ...?headers},
          )
          .timeout(AppConstants.apiTimeout);

      return _handleResponse(response);
    } on http.ClientException {
      throw const NetworkException('Error de conexión');
    } catch (e) {
      if (e is AppException) rethrow;
      throw GenericException('Error inesperado: ${e.toString()}');
    }
  }

  Uri _buildUri(String endpoint, Map<String, dynamic>? queryParameters) {
    final uri = Uri.parse('$baseUrl$endpoint');
    if (queryParameters != null && queryParameters.isNotEmpty) {
      return uri.replace(
        queryParameters: queryParameters.map(
          (key, value) => MapEntry(key, value.toString()),
        ),
      );
    }
    return uri;
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) {
        return {};
      }
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else if (response.statusCode == 401) {
      throw const AuthException('No autorizado');
    } else if (response.statusCode == 404) {
      throw const NotFoundException('Recurso no encontrado');
    } else if (response.statusCode >= 500) {
      throw ServerException('Error del servidor', response.statusCode);
    } else {
      throw ServerException(
        'Error en la petición: ${response.statusCode}',
        response.statusCode,
      );
    }
  }
}

/// Excepción genérica para errores no categorizados
class GenericException extends AppException {
  GenericException(super.message);
}


