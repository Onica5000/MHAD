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
const Symbol _referenceKey = #mhadReferenceCopy;

/// The language of the pages being built right now (English by default).
FormLang get currentFormLang =>
    (Zone.current[_formLangKey] as FormLang?) ?? FormLang.en;

/// True while building the Spanish reference copy of the official form (its
/// banners, "do not sign here" notes and reference labels).
bool get isReferenceCopy => (Zone.current[_referenceKey] as bool?) ?? false;

/// Runs [body] with every [tr] beneath it in [lang]. In Spanish this is the
/// reference copy of the official form: marked as a translation everywhere.
T inFormLang<T>(FormLang lang, T Function() body) => runZoned(body,
    zoneValues: {_formLangKey: lang, _referenceKey: lang == FormLang.es});

/// Runs [body] with every [tr] beneath it in [lang], for pages PA MHAD
/// writes for the person in their own language (the legal summary, the
/// checklist, the legal-language version — gap audit V5-C1). Not a
/// translation of the signed form, so none of the reference-copy marks.
T inPersonLang<T>(FormLang lang, T Function() body) => runZoned(body,
    zoneValues: {_formLangKey: lang, _referenceKey: false});

/// The [en] text, or [es] while building Spanish pages. Both sit side by
/// side at each use, so a reviewer reads them together.
String tr(String en, String es) => currentFormLang == FormLang.es ? es : en;

/// Page callbacks (header, footer, background, body) are called later, when
/// the document is laid out and saved, outside the zone that built the
/// pages. Wrap each one with this so it keeps the form language it was
/// created under. A plain pass-through for the English pages.
R Function(A) keepFormLang<A, R>(R Function(A) callback) =>
    Zone.current.bindUnaryCallback(callback);
