import 'package:http/http.dart' as http;

import 'outside_hosts.dart';

/// On web, browsers handle TLS natively. No certificate pinning is needed
/// or even possible — the browser enforces its own certificate validation,
/// and a Dart-side host check would add nothing a malicious page couldn't
/// bypass anyway. Returns a plain HTTP client.
http.Client createPinnedClient() => http.Client();

/// Hosts the app is designed to talk to: [kOutsideHosts], the one list.
///
/// The web client above applies no host restriction of its own: the page's
/// Content-Security-Policy (`web/index.html` `connect-src`, the same list —
/// `csp_test`) is what the browser enforces.
bool isAllowedHost(String host) => kOutsideHosts.contains(host);
