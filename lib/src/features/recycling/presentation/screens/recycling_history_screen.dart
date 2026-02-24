import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/formatters.dart';
import '../../application/providers/recycling_provider.dart';

/// Pantalla de historial de reciclaje
class RecyclingHistoryScreen extends ConsumerWidget {
  const RecyclingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(recyclingHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Reciclaje'),
      ),
      body: historyAsync.when(
        data: (deliveries) {
          if (deliveries.isEmpty) {
            return const EmptyStateWidget(
              message: 'Aún no has realizado entregas de reciclaje',
              icon: Icons.recycling_outlined,
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(recyclingHistoryProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: deliveries.length,
              itemBuilder: (context, index) {
                final delivery = deliveries[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: const Icon(Icons.recycling, color: Colors.white),
                    ),
                    title: Text('Entrega #${delivery.id}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fecha: ${Formatters.formatDateTime(delivery.deliveryDate)}',
                        ),
                        Text(
                          'Peso: ${Formatters.formatWeight(delivery.weightKg)}',
                        ),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          Formatters.formatEcoCoins(delivery.ecoCoinsGenerated),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          delivery.status.name,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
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

