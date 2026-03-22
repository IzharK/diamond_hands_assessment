part of 'watchlist_bloc.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWatchlistEvent extends WatchlistEvent {
  const LoadWatchlistEvent();
}

class ReorderStocksEvent extends WatchlistEvent {
  const ReorderStocksEvent({
    required this.oldIndex,
    required this.newIndex,
  });

  final int oldIndex;
  final int newIndex;

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class DeleteStockEvent extends WatchlistEvent {
  const DeleteStockEvent({required this.index});

  final int index;

  @override
  List<Object?> get props => [index];
}

class RefreshWatchlistEvent extends WatchlistEvent {
  const RefreshWatchlistEvent();
}

class SaveWatchlistOrderEvent extends WatchlistEvent {
  const SaveWatchlistOrderEvent({required this.stocks});

  final List<Stock> stocks;

  @override
  List<Object?> get props => [stocks];
}
