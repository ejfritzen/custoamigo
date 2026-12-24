import 'package:dio/dio.dart';

/// Pure Dart (no Flutter imports) so it can be unit-tested and run from scripts.

/// Turns what the user typed into a clean server address, or null when it is not an address.
/// Accepts "192.168.1.3:8180", "http://host:8180/", "http://host:8180/api/v1"...
String? normalizeServerUrl(String input) {
  var text = input.trim();
  if (text.isEmpty) return null;
  if (!text.contains('://')) text = 'http://$text';

  final uri = Uri.tryParse(text);
  if (uri == null || uri.host.isEmpty || (uri.scheme != 'http' && uri.scheme != 'https')) {
    return null;
  }

  var path = uri.path;
  while (path.endsWith('/')) {
    path = path.substring(0, path.length - 1);
  }
  for (final suffix in ['/api/v1', '/api']) {
    if (path.endsWith(suffix)) path = path.substring(0, path.length - suffix.length);
  }

  final port = uri.hasPort ? ':${uri.port}' : '';
  return '${uri.scheme}://${uri.host}$port$path';
}

enum ProbeResult {
  ok,

  /// Nobody answered: wrong IP/port, server off, or a different network.
  unreachable,

  /// Something answered, but it is not the CustoAmigo API (e.g. the app's web page).
  notApi,
}

/// Asks the public animals list; a real CustoAmigo API answers JSON with "data" and "meta".
Future<ProbeResult> probeServer(String baseUrl, {Dio? client}) async {
  final dio = client ??
      Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 6),
        receiveTimeout: const Duration(seconds: 6),
        validateStatus: (_) => true,
      ));
  try {
    final res = await dio.get(
      '$baseUrl/api/v1/animals',
      queryParameters: {'per_page': 1},
      options: Options(headers: {'Accept': 'application/json'}, validateStatus: (_) => true),
    );
    final data = res.data;
    if (res.statusCode == 200 && data is Map && data.containsKey('data') && data.containsKey('meta')) {
      return ProbeResult.ok;
    }
    return ProbeResult.notApi;
  } on DioException {
    return ProbeResult.unreachable;
  } catch (_) {
    return ProbeResult.unreachable;
  }
}
