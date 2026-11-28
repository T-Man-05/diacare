import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every key the app asks for must exist in every language file, otherwise the
/// UI shows the raw key (for example "noData") instead of text.
void main() {
  final source = File('lib/l10n/app_localizations.dart').readAsStringSync();
  final keys = RegExp(r"translate\('([^']+)'")
      .allMatches(source)
      .map((match) => match.group(1)!)
      .toSet();

  bool resolves(Map<String, dynamic> table, String key) {
    dynamic current = table;
    for (final part in key.split('.')) {
      if (current is! Map<String, dynamic> || !current.containsKey(part)) {
        return false;
      }
      current = current[part];
    }
    return true;
  }

  for (final language in ['en', 'fr', 'ar']) {
    test('$language defines every translation key', () {
      final table = jsonDecode(
        File('assets/l10n/$language.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final missing = keys.where((key) => !resolves(table, key)).toList()
        ..sort();
      expect(missing, isEmpty);
    });
  }
}
