import 'package:diacare/config/api_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ApiConfig.normalizeServerUrl', () {
    test('adds http and the API path to a bare host and port', () {
      expect(ApiConfig.normalizeServerUrl('192.168.1.20:8000'),
          'http://192.168.1.20:8000/api/v1');
    });

    test('keeps https and drops trailing slashes', () {
      expect(ApiConfig.normalizeServerUrl('https://api.example.com/'),
          'https://api.example.com/api/v1');
    });

    test('keeps an address that already has the API path', () {
      expect(ApiConfig.normalizeServerUrl('http://10.0.2.2:8000/api/v1/'),
          'http://10.0.2.2:8000/api/v1');
    });

    test('rejects empty and non-http addresses', () {
      expect(ApiConfig.normalizeServerUrl('   '), isNull);
      expect(ApiConfig.normalizeServerUrl('ftp://example.com'), isNull);
    });
  });
}
