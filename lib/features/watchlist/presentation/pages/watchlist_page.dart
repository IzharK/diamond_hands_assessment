import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/stock.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/stock_list_item.dart';
import 'edit_watchlist_page.dart';

class WatchlistPage extends StatefulWidget {
  const WatchlistPage({super.key});

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  int _selectedTab = 0;

  final List<String> _tabs = ['Watchlist 1', 'Watchlist 5', 'Watchlist 6'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MarketHeader(),
            _SearchBar(),
            _WatchlistTabs(
              tabs: _tabs,
              selectedIndex: _selectedTab,
              onTabSelected: (i) => setState(() => _selectedTab = i),
            ),
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            _SortByRow(onTap: _openEditScreen),
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            Expanded(child: _StockListBody()),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNav(),
    );
  }

  void _openEditScreen() async {
    final bloc = context.read<WatchlistBloc>();
    final currentState = bloc.state;
    if (currentState is! WatchlistLoadedState) return;

    final result = await Navigator.of(context).push<List<Stock>>(
      MaterialPageRoute(
        builder: (_) => EditWatchlistPage(
          watchlistName: _tabs[_selectedTab],
          initialStocks: List<Stock>.from(currentState.stocks),
        ),
      ),
    );

    if (result != null && mounted) {
      bloc.add(SaveWatchlistOrderEvent(stocks: result));
    }
  }
}

class _MarketHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: _IndexTile(
              label: 'SENSEX 18TH SEP 8...',
              exchange: 'BSE',
              price: '1,225.55',
              change: '+144.50 (13.3...',
              isPositive: true,
            ),
          ),
          const SizedBox(width: 0),
          Container(width: 1, height: 40, color: const Color(0xFFDDDDDD)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: _IndexTile(
                label: 'NIFTY BANK',
                exchange: '',
                price: '54,173.20',
                change: '-13.70 (-0.03...',
                isPositive: false,
                showArrow: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IndexTile extends StatelessWidget {
  const _IndexTile({
    required this.label,
    required this.exchange,
    required this.price,
    required this.change,
    required this.isPositive,
    this.showArrow = false,
  });

  final String label;
  final String exchange;
  final String price;
  final String change;
  final bool isPositive;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final color = isPositive
        ? const Color(0xFF1DB954)
        : const Color(0xFFE53935);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF333333),
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                  ),
                  if (exchange.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    Text(
                      exchange,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111),
                ),
              ),
              Text(
                change,
                style: TextStyle(
                  fontSize: 11,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (showArrow)
          const Icon(Icons.chevron_right, color: Color(0xFF888888), size: 18),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: const Row(
          children: [
            SizedBox(width: 12),
            Icon(Icons.search, color: Color(0xFF888888), size: 18),
            SizedBox(width: 8),
            Text(
              'Search for instruments',
              style: TextStyle(color: Color(0xFF999999), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _WatchlistTabs extends StatelessWidget {
  const _WatchlistTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: tabs.length,
        itemBuilder: (context, i) {
          final isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onTabSelected(i),
            child: Container(
              margin: const EdgeInsets.only(right: 24),
              padding: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: isSelected
                      ? const BorderSide(color: Color(0xFF111111), width: 2)
                      : BorderSide.none,
                ),
              ),
              child: Text(
                tabs[i],
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? const Color(0xFF111111)
                      : const Color(0xFFAAAAAA),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SortByRow extends StatelessWidget {
  const _SortByRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: const Color(0xFFDDDDDD)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.tune, color: Color(0xFF444444), size: 16),
              SizedBox(width: 6),
              Text(
                'Sort by',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF444444),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StockListBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return switch (state) {
          WatchlistInitialState() => _triggerLoad(context),
          WatchlistLoadingState() => const _Spinner(),
          WatchlistLoadedState() => _StockList(stocks: state.stocks),
          WatchlistErrorState() => _ErrorView(message: state.message),
          _ => _triggerLoad(context),
        };
      },
    );
  }

  Widget _triggerLoad(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WatchlistBloc>().add(const LoadWatchlistEvent());
    });
    return const SizedBox.shrink();
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary),
    );
  }
}

class _StockList extends StatelessWidget {
  const _StockList({required this.stocks});

  final List<Stock> stocks;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: stocks.length,
      separatorBuilder: (_, _) =>
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
      itemBuilder: (context, index) {
        return StockListItem(stock: stocks[index]);
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: AppTheme.loss,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF888888)),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () =>
                context.read<WatchlistBloc>().add(const LoadWatchlistEvent()),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF111111);
    const inactiveColor = Color(0xFF888888);

    final items = [
      _NavItem(
        icon: Icons.bookmark_border_rounded,
        label: 'Watchlist',
        active: true,
      ),
      _NavItem(icon: Icons.shopping_cart_outlined, label: 'Orders'),
      _NavItem(icon: Icons.bolt, label: 'GTT+'),
      _NavItem(icon: Icons.work_outline_rounded, label: 'Portfolio'),
      _NavItem(icon: Icons.account_balance_wallet_outlined, label: 'Funds'),
      _NavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFDDDDDD))),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: items.map((item) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  color: item.active ? activeColor : inactiveColor,
                  size: 22,
                ),
                const SizedBox(height: 2),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: item.active ? FontWeight.w600 : FontWeight.w400,
                    color: item.active ? activeColor : inactiveColor,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final bool active;
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });
}
