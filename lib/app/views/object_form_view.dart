import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/object_controller.dart';
import '../models/object_model.dart';

class ObjectFormView extends StatefulWidget {
  const ObjectFormView({super.key});

  @override
  State<ObjectFormView> createState() => _ObjectFormViewState();
}

class _ObjectFormViewState extends State<ObjectFormView> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _data = TextEditingController();
  ApiObject? editing;

  @override
  void initState() {
    super.initState();
    final arg = Get.arguments;
    if (arg is ApiObject) {
      editing = arg;
      _name.text = arg.name;
      _data.text = const JsonEncoder.withIndent('  ').convert(arg.data ?? {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ObjectController>();
    final isEditing = editing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Object' : 'Create Object')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Name *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _data,
                    maxLines: 8,
                    decoration: const InputDecoration(labelText: 'Data (JSON object) *', alignLabelWithHint: true),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Data is required';
                      try {
                        final decoded = json.decode(v.trim());
                        if (decoded is! Map<String, dynamic>) return 'Must be a JSON object { }';
                        return null;
                      } catch (_) {
                        return 'Invalid JSON';
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) return;
                      final map = json.decode(_data.text.trim()) as Map<String, dynamic>;
                      if (isEditing) {
                        final updated = ApiObject(id: editing!.id, name: _name.text.trim(), data: map);
                        final res = await c.updateObject(updated);
                        if (res != null) Get.back(result: res);
                      } else {
                        final created = await c.create(ApiObject(name: _name.text.trim(), data: map));
                        if (created != null) Get.back(result: created);
                      }
                    },
                    child: Text(isEditing ? 'Save Changes (PUT)' : 'Create (POST)'),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
