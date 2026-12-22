/// Turns nested [texts] into a flat map with dot-separated keys.
///
/// `{"who5": {"title": "WHO-5"}}` becomes `{"who5.title": "WHO-5"}`, which is
/// the format CARP apps and servers use. Maps which are already flat stay the
/// same.
///
/// Research Package has the same function, but only from version 3.
Map<String, String> flattenTexts(Map<String, dynamic> texts) {
  final flat = <String, String>{};

  void visit(String prefix, Map<dynamic, dynamic> map) =>
      map.forEach((key, value) {
        final path = prefix.isEmpty ? '$key' : '$prefix.$key';
        value is Map ? visit(path, value) : flat[path] = '$value';
      });

  visit('', texts);
  return flat;
}
