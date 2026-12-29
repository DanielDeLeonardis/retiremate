import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Clock function returning the current local [DateTime].
///
/// Override [clockProvider] in tests and living screenshots for deterministic
/// age calculations and default snapshot labels.
typedef Clock = DateTime Function();

final clockProvider = Provider<Clock>((ref) => DateTime.now);
