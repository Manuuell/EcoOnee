# Guía de Integración de OpenAI API en Flutter

## Documentación de Referencia

- **Documentación oficial de OpenAI API**: https://platform.openai.com/docs/api-reference
- **Guía de Chat Completions**: https://platform.openai.com/docs/guides/text-generation/chat-completions-api
- **Ejemplos de uso**: https://platform.openai.com/examples

## Estructura de la API

### Endpoint
```
POST https://api.openai.com/v1/chat/completions
```

### Headers Requeridos
```dart
{
  'Content-Type': 'application/json',
  'Authorization': 'Bearer YOUR_API_KEY'
}
```

### Body de la Petición
```json
{
  "model": "gpt-3.5-turbo",
  "messages": [
    {
      "role": "system",
      "content": "Eres un asistente útil."
    },
    {
      "role": "user",
      "content": "¿Cómo puedo reciclar mejor?"
    }
  ],
  "temperature": 0.7,
  "max_tokens": 500
}
```

### Respuesta Exitosa (200)
```json
{
  "id": "chatcmpl-123",
  "object": "chat.completion",
  "created": 1677652288,
  "choices": [{
    "index": 0,
    "message": {
      "role": "assistant",
      "content": "Para reciclar mejor, puedes..."
    },
    "finish_reason": "stop"
  }],
  "usage": {
    "prompt_tokens": 9,
    "completion_tokens": 12,
    "total_tokens": 21
  }
}
```

## Códigos de Error Comunes

- **401 Unauthorized**: API key inválida o faltante
- **429 Too Many Requests**: Límite de solicitudes excedido
- **500 Internal Server Error**: Error del servidor de OpenAI
- **503 Service Unavailable**: Servicio temporalmente no disponible

## Configuración en Flutter Web

### Problema Común
En Flutter web, los archivos `.env` deben estar en la carpeta `assets/` para que se incluyan en el build.

### Solución

1. **Crear el archivo `.env` en la raíz del proyecto:**
   ```env
   OPENAI_API_KEY=sk-tu-api-key-aqui
   ```

2. **Copiar a la carpeta `assets/`:**
   ```powershell
   Copy-Item .env assets\.env -Force
   ```

3. **Configurar en `pubspec.yaml`:**
   ```yaml
   flutter:
     assets:
       - assets/.env
   ```

4. **Cargar en `main.dart`:**
   ```dart
   await dotenv.load(fileName: 'assets/.env');
   ```

## Mejores Prácticas

1. **Nunca subas el archivo `.env` al repositorio**
   - Ya está en `.gitignore`
   - Usa `.env.example` como plantilla

2. **Validar la API key antes de usarla**
   - Debe empezar con `sk-`
   - No debe estar vacía

3. **Manejar errores apropiadamente**
   - 401: API key inválida
   - 429: Límite excedido, esperar antes de reintentar
   - 500/503: Error del servidor, reintentar más tarde

4. **Limitar tokens para controlar costos**
   - `max_tokens`: Limita la longitud de la respuesta
   - `temperature`: Controla la creatividad (0.0-2.0)

5. **Usar system prompts efectivos**
   - Define claramente el rol del asistente
   - Especifica el tono y estilo de respuesta
   - Incluye contexto relevante

## Ejemplo de Uso en el Código

```dart
final response = await http.post(
  Uri.parse('https://api.openai.com/v1/chat/completions'),
  headers: {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer ${dotenv.env['OPENAI_API_KEY']}',
  },
  body: jsonEncode({
    'model': 'gpt-3.5-turbo',
    'messages': [
      {'role': 'system', 'content': 'Eres EcoBot...'},
      {'role': 'user', 'content': userMessage},
    ],
    'temperature': 0.7,
    'max_tokens': 500,
  }),
);
```

## Troubleshooting

### Error: "Variables de entorno no inicializadas"
- Verifica que `dotenv.load()` se ejecute en `main()` antes de `runApp()`
- Asegúrate de que el archivo existe en `assets/.env`
- Reinicia la aplicación después de modificar `.env`

### Error: "API key inválida"
- Verifica que la API key esté completa (empieza con `sk-`)
- Asegúrate de que no hay espacios extra
- Verifica que la API key sea válida en el dashboard de OpenAI

### Error: "Límite de solicitudes excedido"
- Has alcanzado el límite de tu plan
- Espera unos minutos o actualiza tu plan en OpenAI


