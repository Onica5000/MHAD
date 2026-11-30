/// The language the official-form pages are being built in.
///
/// The English form is the legal document and is always what the person
/// signs. A Spanish copy of the filled-in form can be attached **for
/// reference only** (owner decision 2026-11-29, gap audit V5-C3 option 2):
/// translated from the English canon (never the 2008 PA DHS Spanish edition,
/// which differs significantly), marked on every page, with no signature
/// lines of its own.
///
/// The language travels in a [Zone] value so the page builders need no extra
/// parameter: build the Spanish copy inside [inFormLang], and every [tr] call
/// beneath it picks the Spanish text. Outside it, [tr] returns the English
/// exactly as before, so the English pages stay pixel-identical.
library;

import 'dart:async';

enum FormLang { en, es }

const Symbol _formLangKey = #mhadFormLang;

/// The language of the pages being built right now (English by default).
FormLang get currentFormLang =>
    (Zone.current[_formLangKey] as FormLang?) ?? FormLang.en;

/// True while building the Spanish reference copy.
bool get isReferenceCopy => currentFormLang == FormLang.es;

/// Runs [body] with every [tr] beneath it in [lang].
T inFormLang<T>(FormLang lang, T Function() body) =>
    runZoned(body, zoneValues: {_formLangKey: lang});

/// The [en] text, or [es] while building the Spanish reference copy. Both
/// sit side by side at each use, so a reviewer reads them together.
String tr(String en, String es) => isReferenceCopy ? es : en;
