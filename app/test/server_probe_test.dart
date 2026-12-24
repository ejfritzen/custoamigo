import 'package:custoamigo/core/server_probe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('normalizeServerUrl', () {
    test('adds http when the scheme is missing', () {
      expect(normalizeServerUrl('192.168.1.3:8180'), 'http://192.168.1.3:8180');
    });
    test('removes trailing slash and /api/v1', () {
      expect(normalizeServerUrl('http://192.168.1.3:8180/'), 'http://192.168.1.3:8180');
      expect(normalizeServerUrl('http://192.168.1.3:8180/api/v1'), 'http://192.168.1.3:8180');
      expect(normalizeServerUrl('https://custoamigo.fritzen.com.br/api'), 'https://custoamigo.fritzen.com.br');
    });
    test('keeps a sub-path and trims spaces', () {
      expect(normalizeServerUrl('  http://host/custoamigo/  '), 'http://host/custoamigo');
    });
    test('rejects empty and non-http input', () {
      expect(normalizeServerUrl(''), isNull);
      expect(normalizeServerUrl('   '), isNull);
      expect(normalizeServerUrl('ftp://host'), isNull);
      expect(normalizeServerUrl('http://'), isNull);
    });
  });
}
