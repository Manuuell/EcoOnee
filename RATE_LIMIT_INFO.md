# Información sobre Límites de Solicitudes (Rate Limits) de OpenAI

## ¿Qué significa el error 429?

El error **429 "Too Many Requests"** significa que has alcanzado el límite de solicitudes permitidas en tu plan de OpenAI.

## Límites según el Plan

### Plan Gratuito (Tier 1)
- **RPM (Requests Per Minute)**: 3 solicitudes por minuto
- **TPM (Tokens Per Minute)**: 40,000 tokens por minuto
- **RPD (Requests Per Day)**: 200 solicitudes por día

### Plan de Pago (Tier 2+)
- Límites más altos según el nivel de tu plan
- Puedes ver tus límites en: https://platform.openai.com/account/rate-limits

## Soluciones

### Solución Inmediata
1. **Espera unos minutos** antes de intentar nuevamente
2. El error incluye un header `retry-after` que indica cuántos segundos esperar

### Soluciones a Largo Plazo

1. **Actualizar tu Plan**
   - Ve a: https://platform.openai.com/account/billing
   - Actualiza a un plan con límites más altos

2. **Optimizar el Uso**
   - Reduce `max_tokens` en las solicitudes
   - Agrupa múltiples preguntas en una sola solicitud cuando sea posible
   - Implementa caché para respuestas similares

3. **Implementar Rate Limiting en el Cliente**
   - Limita la frecuencia de solicitudes desde la app
   - Agrega un delay entre solicitudes
   - Muestra un contador de solicitudes restantes

## Mejoras Implementadas en el Código

El código ahora:
- ✅ Reintenta automáticamente hasta 2 veces cuando recibe un 429
- ✅ Espera el tiempo indicado en `retry-after` antes de reintentar
- ✅ Muestra mensajes de error más informativos
- ✅ Explica las posibles causas del error

## Verificar tu Uso Actual

Puedes ver tu uso y límites en:
- Dashboard: https://platform.openai.com/usage
- Rate Limits: https://platform.openai.com/account/rate-limits

## Alternativas

Si necesitas más solicitudes sin esperar:
1. **Actualizar el plan** en OpenAI
2. **Usar un modelo más económico** (si aplica)
3. **Implementar un backend proxy** que maneje rate limiting y caché


