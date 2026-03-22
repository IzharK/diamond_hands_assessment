import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/watchlist/data/repositories/watchlist_repository_impl.dart';
import 'features/watchlist/presentation/bloc/watchlist_bloc.dart';
import 'features/watchlist/presentation/pages/watchlist_page.dart';

class DiamondHandsApp extends StatelessWidget {
  const DiamondHandsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WatchlistBloc>(

      create: (_) => WatchlistBloc(
        repository: WatchlistRepositoryImpl(),
      )..add(const LoadWatchlistEvent()),
      child: MaterialApp(
        title: 'Diamond Hands',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const WatchlistPage(),
      ),
    );
  }
}
