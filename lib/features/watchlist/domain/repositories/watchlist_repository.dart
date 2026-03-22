import '../entities/stock.dart';

abstract class WatchlistRepository {

  Future<List<Stock>> getWatchlist();

  Future<void> saveWatchlist(List<Stock> stocks);
}
