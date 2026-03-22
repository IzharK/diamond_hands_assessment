import '../../domain/entities/stock.dart';

class StockModel extends Stock {
  const StockModel({
    required super.symbol,
    required super.name,
    required super.currentPrice,
    required super.priceChange,
    required super.percentChange,
    required super.volume,
    required super.marketCap,
    required super.sparklineData,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      currentPrice: (json['currentPrice'] as num).toDouble(),
      priceChange: (json['priceChange'] as num).toDouble(),
      percentChange: (json['percentChange'] as num).toDouble(),
      volume: json['volume'] as int,
      marketCap: (json['marketCap'] as num).toDouble(),
      sparklineData: (json['sparklineData'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'name': name,
      'currentPrice': currentPrice,
      'priceChange': priceChange,
      'percentChange': percentChange,
      'volume': volume,
      'marketCap': marketCap,
      'sparklineData': sparklineData,
    };
  }

  factory StockModel.fromEntity(Stock stock) {
    return StockModel(
      symbol: stock.symbol,
      name: stock.name,
      currentPrice: stock.currentPrice,
      priceChange: stock.priceChange,
      percentChange: stock.percentChange,
      volume: stock.volume,
      marketCap: stock.marketCap,
      sparklineData: stock.sparklineData,
    );
  }
}
