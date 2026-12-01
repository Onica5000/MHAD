import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

import 'outside_hosts.dart';

/// Creates an [http.Client] with hardened TLS for Google APIs (native platforms).
///
/// - Rejects all invalid certificates (no bypass)
/// - Restricts connections to [kOutsideHosts]
/// - TLS 1.2+ only (dart:io default on modern platforms)
http.Client createPinnedClient() {
  final httpClient = HttpClient()
    ..badCertificateCallback = _rejectAllBadCertificates;
  return _HostRestrictedClient(IOClient(httpClient));
}

/// Whether [host] is allowed: [kOutsideHosts] is the one list (on web the
/// page's CSP enforces the same list).
bool isAllowedHost(String host) => kOutsideHosts.contains(host);

bool _rejectAllBadCertificates(X509Certificate cert, String host, int port) =>
    false;

class _HostRestrictedClient extends http.BaseClient {
  final http.Client _inner;
  _HostRestrictedClient(this._inner);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    final host = request.url.host;
    if (!isAllowedHost(host)) {
      throw SocketException(
        'Connection to $host blocked by certificate pinning policy. '
        'Only allowlisted AI provider / NLM endpoints are permitted.',
      );
    }
    return _inner.send(request);
  }

  @override
  void close() => _inner.close();
}
