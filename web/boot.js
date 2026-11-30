// Start-up script for index.html, loaded before flutter_bootstrap.js. It is a
// file rather than inline <script> blocks so the page's Content-Security-
// Policy can refuse ALL inline script (gap audit V5-D3).

// 1. Belt-and-suspenders service-worker cleanup. Flutter already ships a
// self-unregistering SW stub (`flutter_service_worker.js`) — on activate it
// calls `registration.unregister()` and reloads every open tab onto the fresh
// build. This adds a second cleanup pass on every page load: it unregisters
// any SW still attached and clears the origin's Cache Storage. If Flutter ever
// changes the stub, this keeps the no-stale-SW guarantee. It runs before
// flutter_bootstrap.js so cleanup is in flight while Flutter loads; with no SW
// present it is a no-op.
if ('serviceWorker' in navigator) {
  navigator.serviceWorker.getRegistrations().then(function (regs) {
    regs.forEach(function (r) { r.unregister(); });
  }).catch(function () { /* no SW or permission denied — ignore */ });
}
if ('caches' in window) {
  caches.keys().then(function (keys) {
    keys.forEach(function (k) { caches.delete(k); });
  }).catch(function () { /* ignore */ });
}

// 2. pdf.js for the Export page's PDF preview (printing package), served with
// the app instead of from unpkg.com, so no code from another site runs in the
// app. Pinned to the version printing 5.15.1 expects: pdfjs-dist 6.2.108 (ES
// modules pdf.min.mjs + pdf.worker.min.mjs; Apache-2.0, web/pdfjs/LICENSE).
// Bump both together (test/unit/pdfjs_bundle_test.dart). A full URL, not
// 'pdfjs/': printing loads pdf.js with import(), which rejects a bare
// 'pdfjs/…' path ("Failed to resolve module specifier").
window.dartPdfJsBaseUrl = new URL('pdfjs/', document.baseURI).href;

// 2b. The printing package loads pdf.js by calling window.eval with two fixed
// snippets (printing_web.dart: "is pdf.js loaded?" and an import() of
// pdf.min.mjs). The CSP refuses eval, which broke the PDF preview, so those
// two snippets are answered here without eval — the import only from this
// app's own pdfjs/ folder. Anything else still reaches the real eval, which
// the CSP refuses. test/unit/pdfjs_bundle_test.dart fails if a printing
// update changes the snippets.
(function () {
  var realEval = window.eval;
  var squash = function (s) { return s.replace(/\s+/g, ''); };
  var HAS_PDFJS = squash(
      'typeof pdfjsLib !== "undefined" && pdfjsLib.GlobalWorkerOptions.workerSrc != "";');
  var IMPORT = /^\(asyncfunction\(\)\{varm=awaitimport\("([^"]+)"\);window\.pdfjsLib=m;m\.GlobalWorkerOptions\.workerSrc="([^"]+)";\}\)\(\)$/;
  window.eval = function (src) {
    if (typeof src === 'string') {
      var s = squash(src);
      if (s === HAS_PDFJS) {
        return typeof window.pdfjsLib !== 'undefined' &&
            window.pdfjsLib.GlobalWorkerOptions.workerSrc != '';
      }
      var m = IMPORT.exec(s);
      var base = window.dartPdfJsBaseUrl;
      if (m && m[1].indexOf(base) === 0 && m[2].indexOf(base) === 0) {
        return import(m[1]).then(function (lib) {
          window.pdfjsLib = lib;
          lib.GlobalWorkerOptions.workerSrc = m[2];
        });
      }
    }
    return realEval(src);
  };
})();

// 3. Hide the boot splash and the legal footer once the Flutter app has drawn
// its first frame.
window.addEventListener('flutter-first-frame', function () {
  var splash = document.getElementById('boot-splash');
  if (splash) splash.remove();
  var footer = document.getElementById('legal-footer');
  if (footer) footer.style.display = 'none';
});
