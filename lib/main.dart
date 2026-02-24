import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'src/core/config/app_router.dart';
import 'src/core/config/app_theme.dart';
import 'src/core/config/app_constants.dart';
import 'src/core/providers/theme_provider.dart';

/// Punto de entrada de la aplicación EcoOne
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Cargar variables de entorno
  // En Flutter web, los assets deben estar en la carpeta assets/
  bool envLoaded = false;
  
  // Intentar cargar desde assets/.env (recomendado para web)
  try {
    await dotenv.load(fileName: 'assets/.env');
    envLoaded = true;
    debugPrint('✓ Archivo .env cargado correctamente desde assets/.env');
    if (dotenv.env['OPENAI_API_KEY']?.isNotEmpty ?? false) {
      debugPrint('✓ OPENAI_API_KEY encontrada y configurada');
    } else {
      debugPrint('⚠ OPENAI_API_KEY está vacía en el archivo .env');
    }
  } catch (e) {
    debugPrint('⚠ No se pudo cargar assets/.env: $e');
  }
  
  // Si no se cargó desde assets, intentar desde la raíz
  if (!envLoaded) {
    try {
      await dotenv.load(fileName: '.env');
      envLoaded = true;
      debugPrint('✓ Archivo .env cargado desde la raíz');
      if (dotenv.env['OPENAI_API_KEY']?.isNotEmpty ?? false) {
        debugPrint('✓ OPENAI_API_KEY encontrada y configurada');
      } else {
        debugPrint('⚠ OPENAI_API_KEY está vacía en el archivo .env');
      }
    } catch (e2) {
      debugPrint('⚠ No se pudo cargar .env desde la raíz: $e2');
    }
  }
  
  if (!envLoaded) {
    debugPrint('⚠ ADVERTENCIA: No se pudo cargar ningún archivo .env');
    debugPrint('⚠ El chatbot no funcionará hasta que configures OPENAI_API_KEY');
    debugPrint('⚠ Instrucciones:');
    debugPrint('   1. Asegúrate de que el archivo .env existe en assets/.env');
    debugPrint('   2. El archivo debe contener: OPENAI_API_KEY=tu-api-key-aqui');
    debugPrint('   3. Ejecuta: Copy-Item .env assets\\.env -Force');
  }

  runApp(
    const ProviderScope(
      child: EcoOneApp(),
    ),
  );
}

/// Widget raíz de la aplicación
class EcoOneApp extends ConsumerWidget {
  const EcoOneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: AppRouter.router,
    );
  }
}
