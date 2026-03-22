part of 'watchlist_bloc.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitialState extends WatchlistState {
  const WatchlistInitialState();
}

class WatchlistLoadingState extends WatchlistState {
  const WatchlistLoadingState();
}

class WatchlistLoadedState extends WatchlistState {
  const WatchlistLoadedState({
    required this.stocks,
    this.isReordering = false,
  });

  final List<Stock> stocks;
  final bool isReordering;

  WatchlistLoadedState copyWith({
    List<Stock>? stocks,
    bool? isReordering,
  }) {
    return WatchlistLoadedState(
      stocks: stocks ?? this.stocks,
      isReordering: isReordering ?? this.isReordering,
    );
  }

  @override
  List<Object?> get props => [stocks, isReordering];
}

class WatchlistErrorState extends WatchlistState {
  const WatchlistErrorState({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
