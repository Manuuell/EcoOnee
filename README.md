<div align="center">

# ♻️ EcoOne

**Aplicación móvil de reciclaje urbano con sistema de recompensas EcoCoins**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?style=for-the-badge&logo=dart)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.6-00BCD4?style=for-the-badge)](https://riverpod.dev)
[![License](https://img.shields.io/badge/Licencia-Privada-red?style=for-the-badge)](LICENSE)

</div>

---

## 📖 Descripción

**EcoOne** es una aplicación móvil multiplataforma que incentiva el reciclaje urbano mediante un sistema de recompensas basado en **EcoCoins** — una moneda digital ecológica. La plataforma conecta cuatro actores clave:

| Actor | Rol |
|---|---|
| 🏙️ **Ciudadano** | Entrega materiales reciclables y acumula EcoCoins |
| 🏭 **Operador** | Registra entregas y genera códigos QR en los centros |
| 🏪 **Comercio** | Acepta EcoCoins como método de pago/descuento |
| 🛠️ **Administrador** | Gestiona usuarios, centros, materiales y configuraciones |

---

## ✨ Características

### 👤 Ciudadano
- 📱 Registro e inicio de sesión
- 💰 Billetera de EcoCoins con historial de movimientos
- 📦 Historial completo de entregas de reciclaje
- 📲 Escaneo de códigos QR para acreditar entregas
- 🗺️ Mapa y listado de centros EcoOne cercanos
- 👥 Sistema de referidos con recompensas
- 🎁 Canje de EcoCoins por beneficios y descuentos
- 🤖 **Chat inteligente con IA** (asistente eco-amigable)

### 🏭 Operador
- ✅ Registro de entregas por material (PET, vidrio, papel, aluminio...)
- 📄 Generación de códigos QR únicos por entrega
- 📊 Gestión de inventario por tipo de material
- 📅 Reportes diarios de actividad

### 🛠️ Administrador
- 📈 Dashboard con métricas de impacto ambiental
- 👥 Gestión de usuarios, centros y comercios
- 💡 Configuración de reglas de EcoCoins
- 📋 Gestión de materiales reciclables

### 🏪 Comercio
- 🏷️ Gestión de perfil y beneficios ofrecidos
- 📜 Historial de canjes realizados
- 📊 Métricas de impacto e interacciones

---

## 🏗️ Arquitectura

El proyecto sigue **Clean Architecture** con separación estricta por capas y módulos de features:

```
lib/
├── main.dart                    # Punto de entrada
└── src/
    ├── core/                    # Código base compartido
    │   ├── config/             # Rutas, tema, constantes
    │   ├── errors/             # Manejo de errores
    │   ├── network/            # Cliente HTTP
    │   ├── providers/          # Providers globales
    │   ├── utils/              # Validadores, formateadores
    │   └── widgets/            # Widgets reutilizables
    │
    └── features/               # Módulos por funcionalidad
        ├── auth/               # ├── domain / application / infrastructure / presentation
        ├── citizen/            # Módulo ciudadano
        ├── wallet/             # Billetera EcoCoins
        ├── recycling/          # Entregas y reciclaje
        ├── centers/            # Centros EcoOne
        ├── referrals/          # Sistema de referidos
        ├── redemptions/        # Canjes en comercios
        ├── chat/               # Chat con IA (OpenAI)
        ├── qr/                 # Gestión de QR
        ├── operator/           # Módulo operador
        ├── admin/              # Módulo administrador
        └── commerce/           # Módulo comercio
```

Cada feature sigue el patrón de 4 capas:

```
feature/
├── domain/          # Entidades, modelos, contratos (interfaces)
├── application/     # Providers, controllers, casos de uso
├── infrastructure/  # Repositorios, servicios, implementaciones
└── presentation/    # Pantallas (Screens) y widgets de UI
```

---

## 🛠️ Tecnologías

| Tecnología | Uso |
|---|---|
| **Flutter 3.x** | Framework UI multiplataforma |
| **Dart 3.7+** | Lenguaje con null safety |
| **Riverpod 2.6** | Gestión de estado reactivo |
| **go_router** | Navegación declarativa |
| **OpenAI API** | Chat asistente inteligente |
| **qr_flutter** | Generación de códigos QR |
| **shared_preferences** | Persistencia local |
| **flutter_dotenv** | Variables de entorno |
| **freezed** | Clases inmutables con code generation |
| **json_serializable** | Serialización JSON |
| **http** | Cliente HTTP para APIs |

---

## 🚀 Instalación y Configuración

### Prerrequisitos
- [Flutter SDK](https://flutter.dev/docs/get-started/install) `^3.7.2`
- Dart SDK `^3.7.2`
- Una cuenta de OpenAI con API Key (para el chatbot)

### 1. Clonar el repositorio

```bash
git clone https://github.com/Manuuell/EcoOne.git
cd EcoOne
```

### 2. Configurar variables de entorno

Crea el archivo `.env` en la raíz del proyecto:

```bash
OPENAI_API_KEY=tu_api_key_aqui
```

Luego copiarlo a la carpeta de assets:

```bash
# Windows
Copy-Item .env assets\.env -Force

# macOS / Linux
cp .env assets/.env
```

### 3. Instalar dependencias

```bash
flutter pub get
```

### 4. Ejecutar la aplicación

```bash
flutter run
```

---

## 🧪 Credenciales de Prueba

El sistema incluye usuarios mock para explorar todos los roles:

| Rol | Email | Contraseña |
|---|---|---|
| 🏙️ Ciudadano | `citizen@ecoone.com` | `password123` |
| 🏭 Operador | `operator@ecoone.com` | `password123` |
| 🛠️ Administrador | `admin@ecoone.com` | `password123` |
| 🏪 Comercio | `commerce@ecoone.com` | `password123` |

---

## 📦 Modelos de Dominio

Las entidades principales del sistema:

- **`User`** — Usuario del sistema con su rol asignado
- **`EcoCenter`** — Centro de reciclaje registrado en EcoOne
- **`Material`** — Tipo de material reciclable (PET, vidrio, papel, aluminio...)
- **`RecyclingDelivery`** — Entrega de reciclaje registrada
- **`Wallet`** — Billetera de EcoCoins del usuario
- **`EcoCoinMovement`** — Crédito o débito en la billetera
- **`Commerce`** — Comercio aliado participante
- **`Redemption`** — Canje de EcoCoins por beneficios
- **`Referral`** — Relación de referido entre usuarios

---

## 📊 Estado del Proyecto

La aplicación se encuentra en su **primera iteración** de desarrollo:

| Estado | Característica |
|---|---|
| ✅ | Estructura completa con Clean Architecture |
| ✅ | Modelos de dominio implementados |
| ✅ | Repositorios mock para desarrollo sin backend |
| ✅ | Providers y controllers con Riverpod |
| ✅ | Pantallas base para todos los flujos |
| ✅ | Navegación declarativa con go_router |
| ✅ | Sistema de autenticación básico |
| ✅ | Chat con IA integrado (OpenAI) |
| ✅ | Generación de QR |
| ⏳ | Diseño visual avanzado (UI/UX) |
| ⏳ | Integración con backend real (API REST) |
| ⏳ | Escáner QR con cámara |
| ⏳ | Integración de mapas reales |
| ⏳ | Notificaciones push |
| ⏳ | Tests unitarios y de integración |

---

## 🗺️ Roadmap

- [ ] **v1.1** — UI/UX completo con diseño definitivo
- [ ] **v1.2** — Backend real (API REST / Firebase)
- [ ] **v1.3** — Escáner QR con cámara nativa
- [ ] **v1.4** — Integración de mapas (Google Maps)
- [ ] **v2.0** — Notificaciones push y gamificación avanzada

---

## 🤝 Equipo

Desarrollado por el equipo de **[SentraLabs](https://github.com/Manuuell)**.

---

## 📄 Licencia

Este proyecto es de uso privado y está destinado a desarrollo interno. Todos los derechos reservados.

---

<div align="center">
  <sub>Hecho con 💚 por SentraLabs — <em>Creamos. Probamos. Lanzamos.</em></sub>
</div>
