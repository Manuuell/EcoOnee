import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../../../core/errors/exceptions.dart';

/// Servicio para interactuar con la API de OpenAI
class OpenAIService {
  static const String _baseUrl = 'https://api.openai.com/v1';
  static const String _model = 'gpt-3.5-turbo';

  /// Obtiene la API key desde las variables de entorno
  String get _apiKey {
    try {
      // Verificar que dotenv esté inicializado
      if (!dotenv.isInitialized) {
        throw const AuthException(
          'Variables de entorno no inicializadas. Por favor, reinicia la aplicación después de configurar el archivo .env',
        );
      }
      
      final key = dotenv.env['OPENAI_API_KEY'];
      if (key == null || key.trim().isEmpty) {
        throw const AuthException(
          'OPENAI_API_KEY no está configurada. Por favor:\n'
          '1. Abre el archivo assets/.env\n'
          '2. Agrega: OPENAI_API_KEY=tu-api-key-aqui\n'
          '3. Guarda y reinicia la aplicación',
        );
      }
      
      // Validar que la API key tenga el formato correcto (debe empezar con sk-)
      final trimmedKey = key.trim();
      if (!trimmedKey.startsWith('sk-')) {
        throw const AuthException(
          'Formato de API key inválido. La API key de OpenAI debe empezar con "sk-"',
        );
      }
      
      return trimmedKey;
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException(
        'Error al acceder a la API key: ${e.toString()}',
      );
    }
  }

  /// Envía un mensaje al chatbot y recibe una respuesta
  /// 
  /// [retryCount] es el número de reintentos realizados (máximo 2)
  Future<String> sendMessage({
    required String userMessage,
    required List<Map<String, String>> conversationHistory,
    int retryCount = 0,
  }) async {
    try {
      final messages = <Map<String, String>>[
        {
          'role': 'system',
          'content': _getSystemPrompt(),
        },
        ...conversationHistory,
        {
          'role': 'user',
          'content': userMessage,
        },
      ];

      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': _model,
          'messages': messages,
          'temperature': 0.7,
          'max_tokens': 500,
        }),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw const NetworkException('Tiempo de espera agotado');
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List;
        if (choices.isNotEmpty) {
          final message = choices[0]['message'] as Map<String, dynamic>;
          return message['content'] as String;
        }
        throw const ServerException('No se recibió respuesta del modelo');
      } else if (response.statusCode == 401) {
        throw const AuthException('API key inválida. Verifica tu OPENAI_API_KEY');
      } else if (response.statusCode == 429) {
        // Si es un error 429 y aún tenemos reintentos, esperar y reintentar
        if (retryCount < 2) {
          final retryAfter = response.headers['retry-after'];
          final waitSeconds = retryAfter != null 
              ? int.tryParse(retryAfter) ?? 5 
              : 5;
          
          // Esperar antes de reintentar
          await Future.delayed(Duration(seconds: waitSeconds));
          
          // Reintentar la solicitud
          return sendMessage(
            userMessage: userMessage,
            conversationHistory: conversationHistory,
            retryCount: retryCount + 1,
          );
        }
        
        // Si ya se agotaron los reintentos, lanzar error
        final retryAfter = response.headers['retry-after'];
        String errorMessage = 'Límite de solicitudes excedido.';
        if (retryAfter != null) {
          errorMessage += ' Intenta nuevamente en $retryAfter segundos.';
        } else {
          errorMessage += ' Por favor, espera unos minutos antes de intentar nuevamente.';
        }
        errorMessage += '\n\nEsto puede deberse a:\n'
            '• Plan gratuito con límites bajos\n'
            '• Demasiadas solicitudes en poco tiempo\n'
            '• Límite de rate limiting alcanzado\n\n'
            'Solución: Espera unos minutos o actualiza tu plan en https://platform.openai.com/account/billing';
        throw ServerException(errorMessage);
      } else {
        final errorData = jsonDecode(response.body) as Map<String, dynamic>;
        final errorMessage = errorData['error']?['message'] as String? ??
            'Error desconocido de la API';
        throw ServerException('Error de OpenAI: $errorMessage');
      }
    } on http.ClientException {
      throw const NetworkException('Error de conexión. Verifica tu internet.');
    } catch (e) {
      if (e is AppException) rethrow;
      throw ServerException('Error inesperado: ${e.toString()}');
    }
  }

  /// Prompt del sistema para el chatbot
  String _getSystemPrompt() {
    return '''Eres EcoBot, un asistente virtual amigable y experto en reciclaje de la aplicación EcoOne. Tu misión es ayudar a los usuarios a:

1. **Reciclar mejor**: Proporciona consejos prácticos sobre cómo separar residuos, qué materiales se pueden reciclar, cómo preparar los materiales antes de llevarlos al centro de reciclaje, y mejores prácticas ambientales.

2. **Usar la app EcoOne**: Resuelve dudas sobre cómo usar la aplicación, cómo ganar EcoCoins, cómo canjear recompensas, cómo encontrar centros de reciclaje cercanos, cómo usar el código de referido, y cualquier otra funcionalidad de la app.

3. **Educación ambiental**: Comparte información sobre el impacto del reciclaje, beneficios ambientales, y cómo cada acción cuenta para cuidar el planeta.

Sé conciso, amigable y útil. Si no sabes algo específico sobre la app, sugiere que contacten al soporte. Siempre anima a los usuarios a reciclar más y usar EcoOne.''';
  }
}

