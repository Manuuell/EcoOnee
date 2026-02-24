import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/formatters.dart';
import '../../application/providers/wallet_provider.dart';

/// Pantalla de billetera (Inicio del ciudadano)
class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final walletAsync = ref.watch(walletProvider);
    final movementsAsync = ref.watch(walletMovementsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Billetera'),
      ),
      body: walletAsync.when(
        data: (wallet) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(walletProvider);
              ref.invalidate(walletMovementsProvider);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card de saldo
                  Card(
                    color: Theme.of(context).colorScheme.primary,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Text(
                            'Saldo disponible',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Colors.white.withOpacity(0.9),
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            Formatters.formatEcoCoins(wallet.currentBalance),
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Movimientos recientes',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  movementsAsync.when(
                    data: (movements) {
                      if (movements.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(32.0),
                            child: Text('No hay movimientos aún'),
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: movements.length,
                        itemBuilder: (context, index) {
                          final movement = movements[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: movement.isCredit
                                    ? Colors.green
                                    : Colors.red,
                                child: Icon(
                                  movement.isCredit
                                      ? Icons.add
                                      : Icons.remove,
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(movement.description),
                              subtitle: Text(
                                Formatters.formatDateTime(movement.date),
                              ),
                              trailing: Text(
                                '${movement.isCredit ? '+' : '-'}${Formatters.formatEcoCoins(movement.amount.abs())}',
                                style: TextStyle(
                                  color: movement.isCredit
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    loading: () => const LoadingWidget(),
                    error: (error, stack) => ErrorDisplayWidget(
                      failure: GenericFailure(error.toString()),
                    ),
                  ),
                ],
              ),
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

