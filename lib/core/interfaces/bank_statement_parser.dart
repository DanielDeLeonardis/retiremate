/// Canonical transaction extracted from a raw bank statement file.
///
/// Follows RetireMate's canonical sign convention:
/// - Income / credits are positive (`> 0`).
/// - Expenses / debits are negative (`< 0`).
class RawBankTransaction {
  const RawBankTransaction({
    required this.date,
    required this.amount,
    required this.accountNumber,
    required this.transactionType,
    required this.transactionDetails,
    this.balance,
    this.category,
    this.merchantName,
    this.processedOn,
  });

  final DateTime date;
  final double amount;
  final String accountNumber;
  final String transactionType;
  final String transactionDetails;
  final double? balance;
  final String? category;
  final String? merchantName;
  final DateTime? processedOn;
}

/// Port interface for parsing raw bank export files (CSV, OFX, QIF, etc.).
abstract interface class BankStatementParser {
  /// Identifier of the financial institution / format (e.g. `nab_csv`).
  String get formatId;

  /// Human-readable display name (e.g. `NAB CSV Statement`).
  String get displayName;

  /// Parses raw file content into canonical [RawBankTransaction] rows.
  List<RawBankTransaction> parse(String rawContent);
}
