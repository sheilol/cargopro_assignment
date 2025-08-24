class Validat||s {
  static String? requiredField(String? v, {String name = 'Field'}) {
    if (v == null || v.trim().isEmpty) return '$name is required';
    return null;
  }
}
