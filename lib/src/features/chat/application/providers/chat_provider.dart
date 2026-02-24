import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/chat_message.dart';
import '../../infrastructure/services/openai_service.dart';
import '../../../../core/errors/failures.dart';

/// Provider del servicio de OpenAI
final openAIServiceProvider = Provider<OpenAIService>((ref) {
  return OpenAIService();
});

/// Provider del estado del chat
final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final service = ref.watch(openAIServiceProvider);
  return ChatNotifier(service);
});

/// Estado del chat
class ChatState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final Failure? error;

  ChatState({
    required this.messages,
    this.isLoading = false,
    this.error,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    Failure? error,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Notifier para manejar el estado del chat
class ChatNotifier extends StateNotifier<ChatState> {
  final OpenAIService _service;

  ChatNotifier(this._service) : super(ChatState(messages: [])) {
    _initializeChat();
  }

  /// Inicializa el chat con un mensaje de bienvenida
  void _initializeChat() {
    final welcomeMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content:
          '¡Hola! Soy EcoBot, tu asistente virtual de EcoOne. ¿En qué puedo ayudarte hoy? Puedo ayudarte con:\n\n'
          '♻️ Consejos para reciclar mejor\n'
          '📱 Dudas sobre cómo usar la app\n'
          '🌱 Información sobre impacto ambiental\n\n'
          '¿Qué te gustaría saber?',
      isUser: false,
      timestamp: DateTime.now(),
    );
    state = state.copyWith(messages: [welcomeMessage]);
  }

  /// Envía un mensaje del usuario y obtiene respuesta del bot
  Future<void> sendMessage(String userMessage) async {
    if (userMessage.trim().isEmpty) return;

    // Agregar mensaje del usuario
    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: userMessage,
      isUser: true,
      timestamp: DateTime.now(),
    );

    state = state.copyWith(
      messages: [...state.messages, userMsg],
      isLoading: true,
      error: null,
    );

    try {
      // Preparar historial de conversación para OpenAI
      final conversationHistory = state.messages
          .where((msg) => msg.id != state.messages.first.id) // Excluir mensaje de bienvenida
          .map((msg) => {
                'role': msg.isUser ? 'user' : 'assistant',
                'content': msg.content,
              })
          .toList();

      // Obtener respuesta del bot
      final botResponse = await _service.sendMessage(
        userMessage: userMessage,
        conversationHistory: conversationHistory,
      );

      // Agregar respuesta del bot
      final botMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: botResponse,
        isUser: false,
        timestamp: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, botMsg],
        isLoading: false,
      );
    } catch (e) {
      final failure = e is Failure
          ? e
          : GenericFailure('Error al enviar mensaje: ${e.toString()}');

      state = state.copyWith(
        isLoading: false,
        error: failure,
      );
    }
  }

  /// Limpia el chat y reinicia la conversación
  void clearChat() {
    _initializeChat();
  }
}

