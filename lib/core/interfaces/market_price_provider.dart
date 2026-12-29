/// End-of-day market closing price for an equity or ETF.
class DailyMarketPrice {
  const DailyMarketPrice({
    required this.symbol,
    required this.date,
    required this.closePrice,
    required this.source,
    this.currency = 'AUD',
  });

  final String symbol;
  final DateTime date;
  final double closePrice;
  final String source;
  final String currency;
}

/// Port interface for fetching historical daily security closing prices.
abstract interface class MarketPriceProvider {
  /// Provider identifier (e.g. `yahoo_finance_asx`, `csv_manual`).
  String get providerId;

  /// Fetches daily closing prices for [symbol] between [fromDate] and [toDate]
  /// (inclusive).
  Future<List<DailyMarketPrice>> fetchDailyPrices({
    required String symbol,
    required DateTime fromDate,
    required DateTime toDate,
  });
}
