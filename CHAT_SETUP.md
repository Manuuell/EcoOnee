# Configuración del Chatbot EcoChat

## Requisitos

Para usar el chatbot EcoChat, necesitas una API key de OpenAI.

## Pasos de configuración

1. **Obtén tu API Key de OpenAI:**
   - Ve a https://platform.openai.com/api-keys
   - Inicia sesión o crea una cuenta
   - Crea una nueva API key

2. **Configura el archivo .env:**
   - Copia el archivo `.env.example` a `.env` (si no existe)
   - Abre el archivo `.env`
   - Agrega tu API key:
     ```
     OPENAI_API_KEY=sk-tu-api-key-aqui
     ```

3. **Verifica que el archivo .env esté en la raíz del proyecto:**
   ```
   EcoOne/
   ├── .env          ← Aquí debe estar
   ├── lib/
   ├── pubspec.yaml
   └── ...
   ```

4. **Reinicia la aplicación:**
   - Detén la aplicación si está corriendo
   - Ejecuta `flutter run` nuevamente

## Uso del Chatbot

- El chatbot está disponible en el menú lateral (drawer) como "EcoChat"
- También puedes acceder directamente desde la ruta `/chat`
- El bot ayuda con:
  - Consejos para reciclar mejor
  - Dudas sobre cómo usar la app EcoOne
  - Información sobre impacto ambiental
  - Cómo ganar y canjear EcoCoins

## Notas importantes

- ⚠️ **NUNCA** subas el archivo `.env` al repositorio (ya está en `.gitignore`)
- El archivo `.env` contiene información sensible
- Si compartes el código, usa `.env.example` como plantilla

## Solución de problemas

### Error: "OPENAI_API_KEY no está configurada"
- Verifica que el archivo `.env` existe en la raíz del proyecto
- Verifica que la variable `OPENAI_API_KEY` está escrita correctamente
- Reinicia la aplicación después de modificar `.env`

### Error: "API key inválida"
- Verifica que copiaste la API key completa
- Asegúrate de que no hay espacios extra
- Verifica que la API key es válida en el dashboard de OpenAI

### Error: "Límite de solicitudes excedido"
- Has alcanzado el límite de tu plan de OpenAI
- Espera unos minutos o actualiza tu plan


