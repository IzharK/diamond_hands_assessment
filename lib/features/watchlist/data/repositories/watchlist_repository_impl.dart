import '../../domain/entities/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../models/stock_model.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {

  late List<Stock> _stocks;

  WatchlistRepositoryImpl() {
    _stocks = List<Stock>.from(_seedData);
  }

  @override
  Future<List<Stock>> getWatchlist() async {

    await Future.delayed(const Duration(milliseconds: 300));
    return List<Stock>.unmodifiable(_stocks);
  }

  @override
  Future<void> saveWatchlist(List<Stock> stocks) async {
    _stocks = List<Stock>.from(stocks);
  }

  static final List<StockModel> _seedData = [
    StockModel(
      symbol: 'AAPL',
      name: 'Apple Inc.',
      currentPrice: 189.30,
      priceChange: 2.45,
      percentChange: 1.31,
      volume: 55_432_100,
      marketCap: 2_930_000_000_000,
      sparklineData: [182.0, 183.5, 181.2, 185.0, 186.8, 184.3, 187.5, 189.3],
    ),
    StockModel(
      symbol: 'MSFT',
      name: 'Microsoft Corp.',
      currentPrice: 415.20,
      priceChange: -3.10,
      percentChange: -0.74,
      volume: 21_876_000,
      marketCap: 3_080_000_000_000,
      sparklineData: [420.0, 418.5, 416.0, 419.2, 417.8, 414.5, 416.1, 415.2],
    ),
    StockModel(
      symbol: 'GOOGL',
      name: 'Alphabet Inc.',
      currentPrice: 175.84,
      priceChange: 1.92,
      percentChange: 1.10,
      volume: 18_940_000,
      marketCap: 2_190_000_000_000,
      sparklineData: [171.0, 172.5, 170.8, 173.2, 174.1, 173.5, 175.0, 175.8],
    ),
    StockModel(
      symbol: 'AMZN',
      name: 'Amazon.com Inc.',
      currentPrice: 198.12,
      priceChange: 4.35,
      percentChange: 2.24,
      volume: 33_210_000,
      marketCap: 2_070_000_000_000,
      sparklineData: [190.0, 192.0, 191.5, 193.8, 195.2, 196.0, 197.4, 198.1],
    ),
    StockModel(
      symbol: 'NVDA',
      name: 'NVIDIA Corp.',
      currentPrice: 875.40,
      priceChange: 22.80,
      percentChange: 2.67,
      volume: 47_650_000,
      marketCap: 2_150_000_000_000,
      sparklineData: [840.0, 848.0, 855.5, 850.2, 860.0, 865.3, 870.8, 875.4],
    ),
    StockModel(
      symbol: 'TSLA',
      name: 'Tesla Inc.',
      currentPrice: 177.58,
      priceChange: -5.42,
      percentChange: -2.96,
      volume: 102_340_000,
      marketCap: 565_000_000_000,
      sparklineData: [185.0, 183.0, 180.5, 182.2, 179.0, 178.3, 176.5, 177.6],
    ),
    StockModel(
      symbol: 'META',
      name: 'Meta Platforms',
      currentPrice: 512.30,
      priceChange: 8.75,
      percentChange: 1.74,
      volume: 15_780_000,
      marketCap: 1_310_000_000_000,
      sparklineData: [500.0, 503.5, 505.0, 508.2, 509.5, 510.8, 511.4, 512.3],
    ),
    StockModel(
      symbol: 'JPM',
      name: 'JPMorgan Chase',
      currentPrice: 198.74,
      priceChange: -1.26,
      percentChange: -0.63,
      volume: 9_430_000,
      marketCap: 572_000_000_000,
      sparklineData: [201.0, 200.2, 199.5, 200.8, 199.2, 198.5, 199.1, 198.7],
    ),
    StockModel(
      symbol: 'BRK.B',
      name: 'Berkshire Hathaway',
      currentPrice: 369.45,
      priceChange: 0.85,
      percentChange: 0.23,
      volume: 4_120_000,
      marketCap: 806_000_000_000,
      sparklineData: [367.0, 367.8, 368.2, 368.0, 368.9, 369.1, 369.3, 369.5],
    ),
    StockModel(
      symbol: 'V',
      name: 'Visa Inc.',
      currentPrice: 276.90,
      priceChange: 3.10,
      percentChange: 1.13,
      volume: 6_870_000,
      marketCap: 565_000_000_000,
      sparklineData: [271.0, 272.5, 273.0, 274.2, 275.0, 275.8, 276.2, 276.9],
    ),
  ];
}
