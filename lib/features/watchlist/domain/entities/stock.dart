import 'package:equatable/equatable.dart';

class Stock extends Equatable {

  final String symbol;

  final String name;

  final double currentPrice;

  final double priceChange;

  final double percentChange;

  final int volume;

  final double marketCap;

  final List<double> sparklineData;

  const Stock({
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.priceChange,
    required this.percentChange,
    required this.volume,
    required this.marketCap,
    required this.sparklineData,
  });

  bool get isPositive => priceChange >= 0;

  Stock copyWith({
    String? symbol,
    String? name,
    double? currentPrice,
    double? priceChange,
    double? percentChange,
    int? volume,
    double? marketCap,
    List<double>? sparklineData,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      currentPrice: currentPrice ?? this.currentPrice,
      priceChange: priceChange ?? this.priceChange,
      percentChange: percentChange ?? this.percentChange,
      volume: volume ?? this.volume,
      marketCap: marketCap ?? this.marketCap,
      sparklineData: sparklineData ?? this.sparklineData,
    );
  }

  @override
  List<Object?> get props => [
        symbol,
        name,
        currentPrice,
        priceChange,
        percentChange,
        volume,
        marketCap,
        sparklineData,
      ];
}
