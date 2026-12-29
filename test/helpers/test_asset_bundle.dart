import 'dart:io';

import 'package:flutter/services.dart';

/// Synchronous file-backed [AssetBundle] for unit, widget, and screenshot
/// tests. Avoids async `dart:io` hangs inside Flutter's `FakeAsync` test zone.
class SyncFileAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) {
    final bytes = File(key).readAsBytesSync();
    return Future<ByteData>.value(ByteData.sublistView(bytes));
  }
}
