import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every routed reading page centres its content with the shell's reading
/// inset — `readingPagePadding(context)` on its main scroll view, or a
/// `ReadingColumn` around the page — so on a desktop its scroll view spans
/// the content area (scrollbar at the window edge, the wheel works over the
/// margins) while the text keeps the reading column (2026-11-23). A page
/// that does neither stretches its content across a wide window.
void main() {
  // Pages that lay out their own width: the fill and full-bleed routes and
  // the welcome gates (responsive_shell.dart: _routeFills, fullBleed,
  // _routeHidesSidebar).
  const ownWidth = {
    'HomeScreen', 'EducationScreen', 'WizardScreen',
    // /assistant (fill): the chat, or Ask AI while the API path is hidden.
    'AssistantScreen', 'AskAiScreen',
    'PipelineScreen', 'ExportScreen', 'SignScreen',
    'DisclaimerScreen', 'ModeSelectionScreen', 'OnboardingScreen',
  };
  // Centres itself with readingInsetFor: its page body is also used by
  // full-window pages pushed above the shell.
  const selfCentred = {'ResumeProgressScreen'};

  test('routed reading pages use the reading inset', () {
    final router = File('lib/ui/router.dart').readAsStringSync();
    final routed = RegExp(r'\b([A-Z]\w*Screen)\(')
        .allMatches(router)
        .map((m) => m[1]!)
        .toSet();
    expect(routed.length, greaterThan(15));
    final sources = {
      for (final f in Directory('lib/ui')
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart')))
        f.path: f.readAsStringSync(),
    };
    final bad = <String>[];
    for (final screen in routed.difference(ownWidth)) {
      final entry = sources.entries.where(
          (e) => RegExp('class $screen\\b').hasMatch(e.value));
      if (entry.isEmpty) {
        bad.add('$screen: class not found under lib/ui');
        continue;
      }
      final src = entry.first.value;
      final ok = src.contains('readingPagePadding(') ||
          src.contains('ReadingColumn(') ||
          (selfCentred.contains(screen) && src.contains('readingInsetFor('));
      if (!ok) bad.add('$screen (${entry.first.key})');
    }
    expect(bad, isEmpty,
        reason: 'Use readingPagePadding(context) for the page\'s main scroll '
            'view (or wrap an app-bar page in ReadingColumn):\n'
            '${bad.join('\n')}');
  });
}
