import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The first frame waits for the app scripts, the fonts and a few data files;
/// index.html preloads the scripts and web/boot.js the rest (gap audit V5-G1:
/// 0.8 s sooner on an emulated 9 Mbps phone). Flutter requests fonts and data
/// with fetch(), so a preload only helps if it names the exact file as a
/// fetch; a stale entry downloads a file for nothing (and 404s —
/// tool/web_smoke.py fails on that), a missing one waits again.
void main() {
  final html = File('web/index.html').readAsStringSync();
  final boot = File('web/boot.js').readAsStringSync();
  final listMatch =
      RegExp(r"var files = \[(.*?)\];", dotAll: true).firstMatch(boot);
  final files = RegExp(r"'([^']+)'")
      .allMatches(listMatch?.group(1) ?? '')
      .map((m) => m.group(1)!)
      .toSet();

  test('boot.js preloads as fetch with crossorigin, not on Apple WebKit', () {
    expect(listMatch, isNotNull, reason: 'boot.js has no preload list');
    expect(boot, contains("link.as = 'fetch';"));
    expect(boot, contains("link.crossOrigin = 'anonymous';"));
    // WebKit fetched every one of these twice (it does not match a fetch
    // preload to Flutter's fetch()).
    expect(boot, contains("if (navigator.vendor === 'Apple Computer, Inc.') return;"));
  });

  test('every font in pubspec.yaml is preloaded', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final fonts = RegExp(r'^\s*- asset: (assets/fonts/\S+)$', multiLine: true)
        .allMatches(pubspec)
        .map((m) => 'assets/${m.group(1)}')
        .toList();
    expect(fonts, isNotEmpty);
    for (final f in fonts) {
      expect(files, contains(f), reason: '$f is not preloaded in web/boot.js');
    }
  });

  test('every preloaded app file exists, and the start-up data is listed', () {
    // Build outputs Flutter writes itself (not in the repo).
    const generated = {
      'assets/FontManifest.json',
      'assets/AssetManifest.bin.json',
      'assets/fonts/MaterialIcons-Regular.otf',
      'assets/fonts/fallback/Roboto-Regular.ttf',
      'assets/packages/cupertino_icons/assets/CupertinoIcons.ttf',
    };
    for (final href in files) {
      if (generated.contains(href)) continue;
      expect(href, startsWith('assets/assets/'), reason: href);
      final file = File(href.substring('assets/'.length));
      expect(file.existsSync(), isTrue, reason: '$href: ${file.path} is gone');
    }
    // main.dart reads these before the first frame.
    for (final f in [
      'app_data.json',
      'educational_content.json',
      'educational_content_es.json',
      'ai_handoff.json',
    ]) {
      expect(files, contains('assets/assets/data/$f'));
    }
  });

  test('index.html preloads the two app scripts before boot.js, never the '
      'display engine', () {
    for (final script in ['flutter_bootstrap.js', 'main.dart.js']) {
      final link = '<link rel="preload" href="$script" as="script">';
      expect(html, contains(link));
      // Before boot.js, whose font and data preloads would crowd them.
      expect(html.indexOf(link),
          lessThan(html.indexOf('<script src="boot.js"></script>')),
          reason: script);
    }
    // Chrome and other browsers get different builds of canvaskit.
    expect('$html$boot'.contains(RegExp(r'preload[^\n]*canvaskit')), isFalse);
    expect(files.where((f) => f.contains('canvaskit')), isEmpty);
  });
}
