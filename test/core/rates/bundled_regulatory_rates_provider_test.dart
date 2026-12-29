import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retiremate/core/interfaces/help_content_provider.dart';
import 'package:retiremate/core/rates/bundled_regulatory_rates_provider.dart';

class _FileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = await File(key).readAsBytes();
    return ByteData.sublistView(bytes);
  }
}

void main() {
  group('BundledRegulatoryRatesProvider', () {
    late BundledRegulatoryRatesProvider provider;

    setUp(() {
      provider = BundledRegulatoryRatesProvider(bundle: _FileAssetBundle());
    });

    test('loads all bundled Australian statutory schedules with HTTPS sources', () async {
      final schedules = await provider.loadAllSchedules();
      expect(schedules, isNotEmpty);

      // Verify caching returns same list on second call.
      final second = await provider.loadAllSchedules();
      expect(identical(schedules, second), isTrue);

      for (final schedule in schedules) {
        final link = AuthoritativeLink(
          label: schedule.name,
          source: schedule.authority,
          url: schedule.sourceUrl,
        );
        expect(
          link.isValidHttps,
          isTrue,
          reason: 'Schedule ${schedule.code} must use a valid HTTPS source URL',
        );
      }
    });

    test('resolves effective-dated ATO schedules across 1 July boundary', () async {
      final fy25 = await provider.getScheduleForDate(
        code: 'ato_super_caps',
        asOfDate: DateTime(2025, 6, 30),
      );
      final fy26 = await provider.getScheduleForDate(
        code: 'ato_super_caps',
        asOfDate: DateTime(2025, 7, 1),
      );

      expect(fy25?.requireValue('transfer_balance_cap_aud'), 1900000.0);
      expect(fy25?.requireValue('sg_rate_pct'), 11.5);
      expect(fy26?.requireValue('transfer_balance_cap_aud'), 2000000.0);
      expect(fy26?.requireValue('sg_rate_pct'), 12.0);
      expect(fy26?.requireValue('downsizer_cap_per_person_aud'), 300000.0);

      final none = await provider.getScheduleForDate(
        code: 'non_existent_code',
        asOfDate: DateTime(2026, 1, 1),
      );
      expect(none, isNull);
    });
  });
}
