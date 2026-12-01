import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mhad/ai/ai_provider.dart';
import 'package:mhad/services/outside_hosts.dart';

/// The page's Content-Security-Policy (web/index.html, gap audit V5-D3) makes
/// the outside-host list browser-enforced: a connection to any host
/// `connect-src` doesn't name is refused. These checks keep it identical to
/// `kOutsideHosts` (+ the font-fallback host), keep inline script and eval
/// out, and fail when code starts calling a host the policy would block.
/// `tool/web_smoke.py` fails on any violation in a real browser.
void main() {
  final html = File('web/index.html').readAsStringSync();
  final meta = RegExp(
          r'<meta http-equiv="Content-Security-Policy" content="([^"]+)">')
      .firstMatch(html);

  Map<String, List<String>> policy() {
    expect(meta, isNotNull, reason: 'web/index.html has no CSP meta tag');
    final out = <String, List<String>>{};
    for (final part in meta!.group(1)!.split(';')) {
      final words = part.trim().split(RegExp(r'\s+'));
      if (words.first.isEmpty) continue;
      out[words.first] = words.sublist(1);
    }
    return out;
  }

  test('the CSP comes before every script', () {
    policy();
    expect(meta!.start, lessThan(html.indexOf('<script')),
        reason: 'a policy only governs what follows it');
  });

  test('no inline script and no eval', () {
    final p = policy();
    expect(RegExp(r'<script(?![^>]*\bsrc=)[^>]*>').hasMatch(html), isFalse,
        reason: 'inline script would be refused: put it in web/boot.js');
    expect(RegExp(r'\son[a-z]+="').hasMatch(html), isFalse,
        reason: 'inline event handlers (onclick=…) would be refused');
    expect(p['script-src'], containsAll(["'self'", "'wasm-unsafe-eval'"]));
    expect(p['script-src'], isNot(contains("'unsafe-inline'")));
    expect(p['script-src'], isNot(contains("'unsafe-eval'")));
    expect(p['default-src'], ["'self'"]);
    // Only blob: — the PDF that Open PDF puts in a new tab inherits this
    // policy, and Safari shows PDFs through a plugin.
    expect(p['object-src'], ['blob:']);
    expect(p['base-uri'], ["'self'"]);
  });

  test('connect-src names exactly the outside hosts', () {
    final hosts = policy()['connect-src']!
        .where((s) => s.startsWith('https://'))
        .map((s) => Uri.parse(s).host)
        .toSet();
    expect(hosts, {...kOutsideHosts, kFontFallbackHost});
    expect(policy()['connect-src'], isNot(contains('*')));
    expect(policy()['connect-src'], isNot(contains('https:')));
  });

  test('every AI provider host is an outside host', () {
    for (final p in AiProvider.values) {
      expect(kAiProviderHosts, contains(p.host), reason: p.name);
    }
  });

  test('code names no host the CSP would block', () {
    // Hosts that appear in code but are never fetched by it: links the person
    // opens, and references written into exports.
    const linkOnly = {
      'aistudio.google.com': 'Gemini key page (link)',
      'platform.claude.com': 'Claude key page (link)',
      'platform.openai.com': 'OpenAI key page (link)',
      'console.x.ai': 'xAI key page (link)',
      'www.disabilityrightspa.org': 'contact website (link)',
      'www.palegis.us': 'statute URI in the FHIR export',
      'www.legis.state.pa.us': 'statute authority in the FHIR export',
      'github.com': 'PDF metadata "creator"',
    };
    final url = RegExp(r'https://([a-zA-Z0-9.-]+)');
    final blocked = <String>[];
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      final path = f.path.replaceAll(r'\', '/');
      if (!path.endsWith('.dart') || path.startsWith('lib/l10n/')) continue;
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (lines[i].trimLeft().startsWith('//')) continue;
        for (final m in url.allMatches(lines[i])) {
          final host = m.group(1)!;
          if (host.isEmpty ||
              kOutsideHosts.contains(host) ||
              linkOnly.containsKey(host)) {
            continue;
          }
          blocked.add('$path:${i + 1}: $host');
        }
      }
    }
    expect(blocked, isEmpty,
        reason: 'The CSP refuses connections to these. If the app calls one, '
            'add it to lib/services/outside_hosts.dart, web/index.html '
            'connect-src and the privacy policy; if it is only a link, list '
            'it in linkOnly above.');
  });
}
