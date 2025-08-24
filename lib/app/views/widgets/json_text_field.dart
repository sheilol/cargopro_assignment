import 'package:flutter/material.dart';

class JsonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  const JsonTextField({super.key, required this.controller, this.label = 'JSON data'});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: 6,
      decoration: InputDecoration(labelText: label, alignLabelWithHint: true),
      validator: (v) {
        if (v == null || v.trim().isEmpty) return null;
        try {
          final isObject = v.trim().startsWith('{') && v.trim().endsWith('}');
          if (!isObject) return 'Invalid JSON';
          return null;
        } catch (_) {
          return 'Invalid JSON';
        }
      },
    );
  }
}
