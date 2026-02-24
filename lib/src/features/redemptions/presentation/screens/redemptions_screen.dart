import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_theme.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/utils/formatters.dart';
import '../../../wallet/application/providers/wallet_provider.dart';
import '../../application/providers/redemptions_provider.dart';
import '../../domain/models/commerce.dart';
import '../../domain/models/redemption.dart';
import '../widgets/reward_card.dart';

/// Pantalla de canjes de EcoCoins
class RedemptionsScreen extends ConsumerStatefulWidget {
  const RedemptionsScreen({super.key});

  @override
  ConsumerState<RedemptionsScreen> createState() => _RedemptionsScreenState();
}

class _RedemptionsScreenState extends ConsumerState<RedemptionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final commercesAsync = ref.watch(commercesProvider);
    final redemptionsAsync = ref.watch(userRedemptionsProvider);
    final walletAsync = ref.watch(walletProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Canjes de EcoCoins'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Disponibles', icon: Icon(Icons.store)),
            Tab(text: 'Mis Canjes', icon: Icon(Icons.history)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab de recompensas disponibles
          commercesAsync.when(
            data: (commerces) {
              if (commerces.isEmpty) {
                return const EmptyStateWidget(
                  message: 'No hay comercios disponibles',
                  icon: Icons.store_outlined,
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Saldo disponible
                    walletAsync.when(
                      data: (wallet) => Card(
                        color: AppTheme.primaryColor,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.account_balance_wallet,
                                color: Colors.white,
                                size: 32,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Saldo disponible',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      Formatters.formatEcoCoins(
                                        wallet.currentBalance,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      loading: () => const Card(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),
                      error: (_, __) => const SizedBox.shrink(),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Recompensas Disponibles',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Lista de recompensas (usando los mismos datos del dashboard)
                    SizedBox(
                      height: 180,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          RewardCard(
                            title: 'Descuento Tienda Eco',
                            description: '10% en tienda online sostenible',
                            ecoCoinsCost: 500,
                          ),
                          SizedBox(width: 12),
                          RewardCard(
                            title: 'Entrada Museo Natural',
                            description: 'Entrada gratuita al museo',
                            ecoCoinsCost: 1000,
                          ),
                          SizedBox(width: 12),
                          RewardCard(
                            title: 'Árbol Plantado',
                            description: 'Plantaremos un árbol en tu nombre',
                            ecoCoinsCost: 750,
                          ),
                          SizedBox(width: 12),
                          RewardCard(
                            title: 'Membresía Premium',
                            description: '1 mes acceso premium',
                            ecoCoinsCost: 1500,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Comercios Aliados',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: commerces.length,
                      itemBuilder: (context, index) {
                        final commerce = commerces[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppTheme.primaryColor,
                              child: const Icon(
                                Icons.store,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(commerce.name),
                            subtitle: Text('${commerce.type} • ${commerce.address}'),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () {
                              // TODO: Mostrar detalles del comercio
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error: ${error.toString()}'),
            ),
          ),

          // Tab de historial de canjes
          redemptionsAsync.when(
            data: (redemptions) {
              if (redemptions.isEmpty) {
                return const EmptyStateWidget(
                  message: 'Aún no has realizado canjes',
                  icon: Icons.shopping_cart_outlined,
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(userRedemptionsProvider);
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: redemptions.length,
                  itemBuilder: (context, index) {
                    final redemption = redemptions[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppTheme.accentColor,
                          child: const Icon(
                            Icons.card_giftcard,
                            color: Colors.white,
                          ),
                        ),
                        title: Text(redemption.benefitDescription),
                        subtitle: Text(
                          Formatters.formatDateTime(redemption.date),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '-${Formatters.formatEcoCoins(redemption.ecoCoinsUsed)}',
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(
              child: Text('Error: ${error.toString()}'),
            ),
          ),
        ],
      ),
    );
  }
}

