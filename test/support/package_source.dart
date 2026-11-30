import 'dart:convert';
import 'dart:io';

/// A file inside the resolved copy of [package] (the version pubspec.lock
/// picked), found through .dart_tool/package_config.json — for tests that
/// keep a bundled web file in step with the package that loads it.
File packageFile(String package, String path) {
  final config = jsonDecode(
          File('.dart_tool/package_config.json').readAsStringSync())
      as Map<String, dynamic>;
  final pkg = (config['packages'] as List)
      .cast<Map<String, dynamic>>()
      .firstWhere((p) => p['name'] == package);
  var root = Uri.parse(pkg['rootUri'] as String);
  if (!root.path.endsWith('/')) root = root.replace(path: '${root.path}/');
  if (!root.isAbsolute) {
    root = Directory('.dart_tool').absolute.uri.resolveUri(root);
  }
  return File.fromUri(root.resolve(path));
}
