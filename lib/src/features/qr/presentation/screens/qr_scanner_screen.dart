import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_routes.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../recycling/application/providers/recycling_provider.dart';
import '../../../wallet/application/providers/wallet_provider.dart';
import '../../../auth/application/providers/auth_provider.dart';

/// Pantalla de escáner QR para acreditar entregas
/// 
/// El usuario escanea el código QR que le entrega el operador
/// para acreditar su entrega de reciclaje y recibir EcoCoins.
class QrScannerScreen extends ConsumerStatefulWidget {
  const QrScannerScreen({super.key});

  @override
  ConsumerState<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends ConsumerState<QrScannerScreen> {
  bool _isProcessing = false;

  Future<void> _processQrCode(String qrCode) async {
    if (_isProcessing) return;

    setState(() => _isProcessing = true);

    try {
      // Simular procesamiento del QR
      await Future.delayed(const Duration(seconds: 1));

      // En producción, aquí se validaría el QR con el backend
      // Por ahora, simulamos que se acredita la entrega
      
      if (mounted) {
        // Mostrar diálogo de éxito
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: AppTheme.primaryColor,
                  size: 32,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Entrega Acreditada'),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Código QR: $qrCode',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text('Tu entrega ha sido acreditada exitosamente.'),
                const SizedBox(height: 8),
                const Text('Los EcoCoins se han agregado a tu billetera.'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.pop();
                },
                child: const Text('Ver Billetera'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.pop();
                },
                child: const Text('Aceptar'),
              ),
            ],
          ),
        );

        // Invalidar providers para refrescar datos
        ref.invalidate(walletProvider);
        ref.invalidate(recyclingHistoryProvider);
      }
    } catch (e) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.error, color: Colors.red),
                SizedBox(width: 12),
                Text('Error'),
              ],
            ),
            content: Text('Error al procesar el código QR: ${e.toString()}'),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Aceptar'),
              ),
            ],
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear QR'),
      ),
      body: _isProcessing
          ? const LoadingWidget(message: 'Procesando código QR...')
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icono de QR grande
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppTheme.lightGreen,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppTheme.primaryColor,
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.qr_code_scanner,
                        size: 120,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Escanea el código QR',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'El operador del centro te entregará un código QR único después de registrar tu entrega de reciclaje.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Botón para simular escaneo (en producción usaría qr_code_scanner)
                    ElevatedButton.icon(
                      onPressed: () {
                        // Simular escaneo de QR
                        // En producción, aquí se abriría la cámara
                        final mockQrCode = 'QR${DateTime.now().millisecondsSinceEpoch}';
                        _processQrCode(mockQrCode);
                      },
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Abrir Escáner'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Información adicional
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  color: AppTheme.primaryColor,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '¿Cómo funciona?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _InfoItem(
                              icon: Icons.recycling,
                              text: 'Entrega tus materiales en el centro',
                            ),
                            _InfoItem(
                              icon: Icons.qr_code,
                              text: 'El operador te dará un código QR',
                            ),
                            _InfoItem(
                              icon: Icons.phone_android,
                              text: 'Escanea el código con esta app',
                            ),
                            _InfoItem(
                              icon: Icons.account_balance_wallet,
                              text: 'Recibe tus EcoCoins automáticamente',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primaryColor),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

