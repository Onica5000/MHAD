import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mhad/l10n/l10n.dart';
import 'package:mhad/services/passphrase/passphrase_lists.dart';
import 'package:mhad/services/passphrase/passphrase_policy.dart';
import 'package:mhad/services/passphrase/passphrase_strength.dart';
import 'package:mhad/ui/theme/app_theme.dart';

/// What a passphrase locks, which decides whether the browser's password
/// manager may keep it (gap audit V5-E2; owner, 2026-11-30).
enum PassphraseUse {
  /// The copy kept on this device for a short while. Never offered to a
  /// password manager: a page can't make a saved password expire, so one
  /// would keep it after the copy is erased. The fields carry no autofill
  /// hint (`autocomplete="off"`) and nothing is submitted to the browser.
  expiringCopy,

  /// A downloaded locked file, which never expires. The person may let the
  /// password manager save the passphrase ([SavePassphraseChoice], off by
  /// default), so it can also be used without being saved on the machine.
  /// The fields carry `new-password` / `current-password` in an
  /// [AutofillGroup]; the browser is asked to save only when the person
  /// chose to ([finishPassphraseAutofill]).
  document,
}

/// Ends the browser's autofill context for the passphrase fields on screen:
/// [save] asks the browser to offer saving them (its own prompt; the person
/// still decides there), otherwise the fields are dropped unsaved. Call it
/// once the passphrase is known to be right, before the fields close.
void finishPassphraseAutofill({required bool save}) =>
    TextInput.finishAutofillContext(shouldSave: save);

/// The opt-in for [PassphraseUse.document]: may this browser's password
/// manager save the passphrase? Off by default — on a shared computer the
/// person types or pastes it each time.
class SavePassphraseChoice extends StatelessWidget {
  const SavePassphraseChoice(
      {required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return CheckboxListTile(
      value: value,
      onChanged: (v) => onChanged(v ?? false),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(l.passphraseSaveChoice),
      subtitle: Text(l.passphraseSaveChoiceHelp),
    );
  }
}

/// A chosen passphrase and how strong it is.
class ChosenPassphrase {
  const ChosenPassphrase(this.passphrase, this.estimate);
  final String passphrase;
  final PassphraseEstimate estimate;
}

/// The words for a crack-time bucket ("hours", "centuries").
String crackTimeLabel(AppLocalizations l, CrackTime t) => switch (t) {
      CrackTime.underAMinute => l.crackTimeUnderAMinute,
      CrackTime.minutes => l.crackTimeMinutes,
      CrackTime.hours => l.crackTimeHours,
      CrackTime.days => l.crackTimeDays,
      CrackTime.months => l.crackTimeMonths,
      CrackTime.years => l.crackTimeYears,
      CrackTime.centuries => l.crackTimeCenturies,
    };

/// Choosing a passphrase: the field, a second entry to catch typos, the
/// owner's rules as a live checklist (at least [kPassphraseMinLength]
/// characters, a lowercase letter, a capital, a symbol or space, not a common
/// passphrase — user decision 2026-11-18) and a strength gauge with how long
/// a guessing attack on a copied file could take.
///
/// [onChanged] gets the passphrase once every rule is met and both entries
/// match, else null.
class PassphraseForm extends StatefulWidget {
  const PassphraseForm({required this.onChanged, required this.use, super.key});

  final ValueChanged<ChosenPassphrase?> onChanged;

  /// Decides whether password managers see the fields ([PassphraseUse]).
  final PassphraseUse use;

  @override
  State<PassphraseForm> createState() => _PassphraseFormState();
}

class _PassphraseFormState extends State<PassphraseForm> {
  final _first = TextEditingController();
  final _second = TextEditingController();
  PassphraseLists? _lists;
  bool _show = false;

  @override
  void initState() {
    super.initState();
    PassphraseLists.load().then((lists) {
      if (mounted) setState(() => _lists = lists);
    });
    _first.addListener(_changed);
    _second.addListener(_changed);
  }

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  Set<PassphraseRequirement> _unmet = PassphraseRequirement.values.toSet();
  PassphraseEstimate? _estimate;

  void _changed() {
    final lists = _lists;
    if (lists == null) return;
    final p = _first.text;
    setState(() {
      _unmet = unmetPassphraseRequirements(p, lists);
      _estimate = p.isEmpty ? null : estimatePassphrase(p, lists);
    });
    final ok = _unmet.isEmpty && p == _second.text && _estimate != null;
    widget.onChanged(ok ? ChosenPassphrase(p, _estimate!) : null);
  }

  String _ruleLabel(AppLocalizations l, PassphraseRequirement r) =>
      switch (r) {
        PassphraseRequirement.minLength =>
          l.passphraseRuleMinLength(kPassphraseMinLength),
        PassphraseRequirement.lowercase => l.passphraseRuleLowercase,
        PassphraseRequirement.uppercase => l.passphraseRuleUppercase,
        PassphraseRequirement.special => l.passphraseRuleSpecial,
        PassphraseRequirement.notCommon => l.passphraseRuleNotCommon,
      };

  InputDecoration _decoration(String label) => InputDecoration(
        labelText: label,
        suffixIcon: IconButton(
          tooltip: _show ? context.l10n.passphraseHide : context.l10n.passphraseShow,
          icon: Icon(_show ? Icons.visibility_off_outlined : Icons.visibility_outlined),
          onPressed: () => setState(() => _show = !_show),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_lists == null) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final matches = _first.text.isNotEmpty && _first.text == _second.text;
    final hints = widget.use == PassphraseUse.document
        ? const [AutofillHints.newPassword]
        : null;
    final fields = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _first,
          obscureText: !_show,
          autofocus: true,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.visiblePassword,
          autofillHints: hints,
          decoration: _decoration(l.passphraseFieldLabel),
        ),
        const SizedBox(height: 12),
        if (_estimate != null) StrengthGauge(estimate: _estimate!),
        const SizedBox(height: 16),
        TextField(
          controller: _second,
          obscureText: !_show,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.visiblePassword,
          autofillHints: hints,
          decoration: _decoration(l.passphraseConfirmLabel),
        ),
      ],
    );
    final entry = hints == null
        ? fields
        // Leaving the page never saves by itself: the screen calls
        // finishPassphraseAutofill with the person's choice.
        : AutofillGroup(
            onDisposeAction: AutofillContextAction.cancel,
            child: fields,
          );
    final rules = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.passphraseNeeds, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        for (final r in PassphraseRequirement.values)
          _Rule(label: _ruleLabel(l, r), met: !_unmet.contains(r)),
        _Rule(label: l.passphraseRuleMatch, met: matches),
        const SizedBox(height: 12),
        Text(l.passphraseTip, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
    // Wide: the checklist beside the fields, so the page isn't a thin
    // strip down the middle of the window (owner, 2026-11-30: no empty
    // space).
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= sideBySideAt
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: entry),
                const SizedBox(width: DesignTokens.space32),
                Expanded(child: rules),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [entry, const SizedBox(height: 16), rules],
            ),
    );
  }

  /// Width at which the checklist moves beside the fields.
  static const double sideBySideAt = 720;
}

class _Rule extends StatelessWidget {
  const _Rule({required this.label, required this.met});
  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = Theme.of(context).mhadPalette;
    final color = met ? p.primary : p.textMuted;
    return Semantics(
      label: '$label: ${met ? l.passphraseRuleMet : l.passphraseRuleNotMet}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(met ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 20, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(label)),
          ],
        ),
      ),
    );
  }
}

/// Four segments filled by strength (weak → strong), the level in words and
/// how long guessing a copied file could take. Never colour alone: the level
/// is always written out.
class StrengthGauge extends StatelessWidget {
  const StrengthGauge({required this.estimate, super.key});
  final PassphraseEstimate estimate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final p = theme.mhadPalette;
    final level = estimate.strength;
    final (name, color) = switch (level) {
      PassphraseStrength.weak => (
          l.passphraseStrengthWeak,
          dark ? SemanticColors.errorAccentDark : SemanticColors.errorAccentLight
        ),
      PassphraseStrength.fair => (
          l.passphraseStrengthFair,
          dark ? SemanticColors.warningTextDark : SemanticColors.warningTextLight
        ),
      PassphraseStrength.good => (l.passphraseStrengthGood, p.primary),
      PassphraseStrength.strong => (
          l.passphraseStrengthStrong,
          dark ? SemanticColors.successTextDark : SemanticColors.successTextLight
        ),
    };
    final title = l.passphraseStrength(name);
    final time = l.passphraseCrackTime(crackTimeLabel(l, estimate.crackTime));
    return Semantics(
      label: '$title. $time',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 0; i < PassphraseStrength.values.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: i <= level.index ? color : p.border,
                      borderRadius: BorderRadius.circular(DesignTokens.radiusXs),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(title,
              style: theme.textTheme.titleSmall?.copyWith(color: color)),
          const SizedBox(height: 4),
          Text(time, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
