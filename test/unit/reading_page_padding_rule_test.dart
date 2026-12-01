import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every routed reading page is a `ReadingPage` (owner, 2026-11-30: "NOT a
/// fan of empty space" — not to be confused with spacing). On a wide window
/// its intro sits in a side pane beside the content instead of one thin
/// centred column with blank bands either side; narrower it is the one
/// centred column it always was (the shell's reading inset). Either way its
/// scroll view spans the content area (scrollbar at the window edge, the
/// wheel works anywhere — 2026-11-23). A page that skips it either leaves
/// the sides of a desktop empty or stretches its text across the window.
/// `tool/empty_space_survey.py` measures what's left.
void main() {
  // Pages that lay out their own width: the fill and full-bleed routes and
  // the welcome gates (responsive_shell.dart: _routeFills, fullBleed,
  // _routeHidesSidebar). Sign's page is ExecutionStep's ReadingPage.
  const ownWidth = {
    'HomeScreen', 'EducationScreen', 'WizardScreen',
    // /assistant (fill): the chat, or Ask AI while the API path is hidden.
    'AssistantScreen', 'AskAiScreen',
    'PipelineScreen', 'ExportScreen', 'SignScreen',
    'DisclaimerScreen', 'ModeSelectionScreen', 'OnboardingScreen',
  };
  // One passphrase field: kept a short centred column (readingInsetFor) —
  // its page body is also used by full-window pages pushed above the shell.
  const selfCentred = {'ResumeProgressScreen'};
  // The owner-only admin tool keeps the plain reading column.
  const singleColumn = {'AdminUpdateScreen'};

  test('routed reading pages are ReadingPages', () {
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
      final ok = src.contains('ReadingPage(') ||
          (selfCentred.contains(screen) && src.contains('readingInsetFor(')) ||
          (singleColumn.contains(screen) && src.contains('ReadingColumn('));
      if (!ok) bad.add('$screen (${entry.first.key})');
    }
    expect(bad, isEmpty,
        reason: 'Build the page with ReadingPage(intro: its PageHero, '
            'children: the rest) — lib/ui/widgets/design/reading_page.dart:\n'
            '${bad.join('\n')}');
  });
}
