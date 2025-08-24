import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/object_controller.dart';
import '../models/object_model.dart';
import '../routes/app_routes.dart';

class ObjectDetailView extends StatelessWidget {
  const ObjectDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ObjectController>();
    final ApiObject obj = Get.arguments as ApiObject;

    return Scaffold(
      appBar: AppBar(
        title: Text(obj.name),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(Routes.form, arguments: obj),
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete?'),
                  content: Text('Are you sure you want to delete ${obj.name}?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                    FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
                  ],
                ),
              );
              if (confirm == true) {
                await controller.delete(obj);
                Get.back();
              }
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ID: ${obj.id ?? '-'}', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              Text('Name', style: Theme.of(context).textTheme.labelLarge),
              Text(obj.name),
              const SizedBox(height: 12),
              Text('Data', style: Theme.of(context).textTheme.labelLarge),
              SelectableText(ApiObject.prettyData(obj.data)),
            ],
          ),
        ),
      ),
    );
  }
}
