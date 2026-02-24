import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/errors/failures.dart';
import '../../application/providers/centers_provider.dart';

/// Pantalla de mapa de centros EcoOne
/// 
/// Por ahora muestra una lista, pero puede integrarse con un mapa real.
class CentersMapScreen extends ConsumerWidget {
  const CentersMapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final centersAsync = ref.watch(centersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Centros EcoOne'),
      ),
      body: centersAsync.when(
        data: (centers) {
          if (centers.isEmpty) {
            return const EmptyStateWidget(
              message: 'No hay centros disponibles',
              icon: Icons.location_off,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(centersProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: centers.length,
              itemBuilder: (context, index) {
                final center = centers[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: const Icon(Icons.location_on, color: Colors.white),
                    ),
                    title: Text(center.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(center.address),
                        const SizedBox(height: 4),
                        Text(
                          'Horario: ${center.schedule}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.5),
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          );
        },
        loading: () => const LoadingWidget(),
        error: (error, stack) => ErrorDisplayWidget(
          failure: GenericFailure(error.toString()),
        ),
      ),
    );
  }
}

