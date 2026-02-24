import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/config/app_routes.dart';
import '../../../recycling/application/providers/recycling_provider.dart';
import '../../../recycling/domain/models/material.dart' as recycling;
import '../../../recycling/domain/models/recycling_delivery.dart';
import '../../../auth/application/providers/auth_provider.dart';

/// Pantalla de registro de entregas para operadores
class DeliveryRegistrationScreen extends ConsumerStatefulWidget {
  const DeliveryRegistrationScreen({super.key});

  @override
  ConsumerState<DeliveryRegistrationScreen> createState() =>
      _DeliveryRegistrationScreenState();
}

class _DeliveryRegistrationScreenState
    extends ConsumerState<DeliveryRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdController = TextEditingController();
  final _weightController = TextEditingController();
  recycling.Material? _selectedMaterial;
  String? _generatedQrCode;

  @override
  void dispose() {
    _userIdController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _registerDelivery() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedMaterial == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona un material')),
      );
      return;
    }

    try {
      final weight = double.parse(_weightController.text);
      final userId = _userIdController.text.trim();

      // Generar código QR único
      _generatedQrCode = 'QR${DateTime.now().millisecondsSinceEpoch}';

      // En producción, aquí se registraría la entrega en el backend
      // Por ahora, simulamos el registro
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green),
                SizedBox(width: 12),
                Text('Entrega Registrada'),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Usuario: $userId'),
                Text('Material: ${_selectedMaterial!.name}'),
                Text('Peso: ${weight} kg'),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Código QR Generado',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _generatedQrCode!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _resetForm();
                },
                child: const Text('Nueva Entrega'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.push(
                    '${AppRoutes.operatorQrGenerator}?code=$_generatedQrCode',
                  );
                },
                child: const Text('Ver QR'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  void _resetForm() {
    _userIdController.clear();
    _weightController.clear();
    setState(() {
      _selectedMaterial = null;
      _generatedQrCode = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final materialsAsync = ref.watch(materialsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Entrega'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Información de la Entrega',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _userIdController,
                        decoration: const InputDecoration(
                          labelText: 'ID de Usuario',
                          hintText: 'Ingresa el ID del usuario',
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa el ID del usuario';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      materialsAsync.when(
                        data: (materials) {
                          return DropdownButtonFormField<recycling.Material>(
                            value: _selectedMaterial,
                            decoration: const InputDecoration(
                              labelText: 'Material',
                              prefixIcon: Icon(Icons.recycling),
                            ),
                            items: materials.map((material) {
                              return DropdownMenuItem(
                                value: material,
                                child: Text(
                                  '${material.name} (${material.ecoCoinsPerKg} EcoCoins/kg)',
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() => _selectedMaterial = value);
                            },
                            validator: (value) {
                              if (value == null) {
                                return 'Selecciona un material';
                              }
                              return null;
                            },
                          );
                        },
                        loading: () => const CircularProgressIndicator(),
                        error: (_, __) => const Text('Error al cargar materiales'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _weightController,
                        decoration: const InputDecoration(
                          labelText: 'Peso (kg)',
                          hintText: '0.0',
                          prefixIcon: Icon(Icons.scale),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Ingresa el peso';
                          }
                          final weight = double.tryParse(value);
                          if (weight == null || weight <= 0) {
                            return 'Ingresa un peso válido';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _registerDelivery,
                  icon: const Icon(Icons.save),
                  label: const Text('Registrar Entrega'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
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

