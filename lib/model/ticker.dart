import 'package:flutter/foundation.dart';

@immutable
class Ticker {
  final String symbol;
  final double price;
  final double high;
  final double low;
  final double volume;
  final double open;
  final double priceChange;
  final double priceChangePercent;
  final double quoteVolume;
  final int eventTime;

  const Ticker({
    required this.symbol,
    required this.price,
    required this.high,
    required this.low,
    required this.volume,
    required this.open,
    required this.priceChange,
    required this.priceChangePercent,
    required this.quoteVolume,
    required this.eventTime,
  });

  factory Ticker.fromJson(Map<String, dynamic> json) {
    return Ticker(
      symbol: json['s'] as String? ?? '',
      price: _parseDouble(json['c']),
      high: _parseDouble(json['h']),
      low: _parseDouble(json['l']),
      volume: _parseDouble(json['v']),
      open: _parseDouble(json['o']),
      priceChange: _parseDouble(json['p']),
      priceChangePercent: _parseDouble(json['P']),
      quoteVolume: _parseDouble(json['q']),
      eventTime: _parseInt(json['E']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      's': symbol,
      'c': price.toString(),
      'o': open.toString(),
      'h': high.toString(),
      'l': low.toString(),
      'v': volume.toString(),
      'q': quoteVolume.toString(),
      'p': priceChange.toString(),
      'P': priceChangePercent.toString(),
      'E': eventTime,
    };
  }

  Ticker copyWith({
    String? symbol,
    double? price,
    double? high,
    double? low,
    double? volume,
    double? open,
    double? priceChange,
    double? priceChangePercent,
    double? quoteVolume,
    int? eventTime,
  }) {
    return Ticker(
      symbol: symbol ?? this.symbol,
      price: price ?? this.price,
      high: high ?? this.high,
      low: low ?? this.low,
      volume: volume ?? this.volume,
      open: open ?? this.open,
      priceChange: priceChange ?? this.priceChange,
      priceChangePercent: priceChangePercent ?? this.priceChangePercent,
      quoteVolume: quoteVolume ?? this.quoteVolume,
      eventTime: eventTime ?? this.eventTime,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  bool get isPositive => priceChange > 0;

  bool get isNegative => priceChange < 0;

  String getFormattedPrice([int decimals = 2]) {
    return price.toStringAsFixed(decimals);
  }

  String getFormattedChangePercent([int decimals = 2]) {
    final sign = priceChangePercent >= 0 ? '+' : '';
    return '$sign${priceChangePercent.toStringAsFixed(decimals)}%';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Ticker &&
        other.symbol == symbol &&
        other.price == price &&
        other.high == high &&
        other.low == low &&
        other.volume == volume &&
        other.open == open &&
        other.priceChange == priceChange &&
        other.priceChangePercent == priceChangePercent &&
        other.quoteVolume == quoteVolume &&
        other.eventTime == eventTime;
  }

  @override
  int get hashCode {
    return Object.hash(
      symbol,
      price,
      high,
      low,
      volume,
      open,
      priceChange,
      priceChangePercent,
      quoteVolume,
      eventTime,
    );
  }

  @override
  String toString() {
    return 'Ticker(symbol: $symbol, price: $price, change: $priceChange ($priceChangePercent%), '
        'high: $high, low: $low, volume: $volume, eventTime: $eventTime)';
  }
}