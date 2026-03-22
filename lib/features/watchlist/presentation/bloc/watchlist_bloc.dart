import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc({required WatchlistRepository repository})
      : _repository = repository,
        super(const WatchlistInitialState()) {
    on<LoadWatchlistEvent>(_onLoadWatchlist);
    on<ReorderStocksEvent>(_onReorderStocks);
    on<DeleteStockEvent>(_onDeleteStock);
    on<RefreshWatchlistEvent>(_onRefreshWatchlist);
    on<SaveWatchlistOrderEvent>(_onSaveWatchlistOrder);
  }

  final WatchlistRepository _repository;

  Future<void> _onLoadWatchlist(
    LoadWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoadingState());
    try {
      final stocks = await _repository.getWatchlist();
      emit(WatchlistLoadedState(stocks: stocks));
    } catch (e) {
      emit(WatchlistErrorState(message: e.toString()));
    }
  }

  Future<void> _onReorderStocks(
    ReorderStocksEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) return;

    final int newIndex = event.newIndex > event.oldIndex
        ? event.newIndex - 1
        : event.newIndex;

    final reordered = List<Stock>.from(currentState.stocks);
    final item = reordered.removeAt(event.oldIndex);
    reordered.insert(newIndex, item);

    emit(currentState.copyWith(stocks: reordered));

    try {
      await _repository.saveWatchlist(reordered);
    } catch (_) {

    }
  }

  Future<void> _onDeleteStock(
    DeleteStockEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) return;

    final updated = List<Stock>.from(currentState.stocks)
      ..removeAt(event.index);
    emit(currentState.copyWith(stocks: updated));

    try {
      await _repository.saveWatchlist(updated);
    } catch (_) {}
  }

  Future<void> _onSaveWatchlistOrder(
    SaveWatchlistOrderEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) return;

    emit(currentState.copyWith(stocks: event.stocks));

    try {
      await _repository.saveWatchlist(event.stocks);
    } catch (_) {}
  }

  Future<void> _onRefreshWatchlist(
    RefreshWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadedState) return;

    try {
      final freshStocks = await _repository.getWatchlist();

      final orderedSymbols =
          currentState.stocks.map((s) => s.symbol).toList();
      final freshMap = {for (final s in freshStocks) s.symbol: s};
      final merged = orderedSymbols
          .map((sym) => freshMap[sym])
          .whereType<Stock>()
          .toList();
      emit(currentState.copyWith(stocks: merged));
    } catch (e) {
      emit(WatchlistErrorState(message: e.toString()));
    }
  }
}
