import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/object_controller.dart';
import '../models/object_model.dart';
import '../routes/app_routes.dart';

class HomeView extends GetView<ObjectController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Objects'),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(Routes.form),
            icon: const Icon(Icons.add),
            tooltip: 'Create',
          ),
          IconButton(
            onPressed: auth.logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Obx(() {
              if (controller.isLoading.value) {
                return const Expanded(child: Center(child: CircularProgressIndicator()));
              }
              if (controller.error.isNotEmpty) {
                return Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(controller.error.value),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: controller.fetchFirstPage,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              if (controller.items.isEmpty) {
                return const Expanded(
                  child: Center(child: Text('No data')),
                );
              }
              return Expanded(
                child: ListView.separated(
                  itemCount: controller.items.length + 1,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    if (index == controller.items.length) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: controller.isMoreLoading.value
                              ? const CircularProgressIndicator()
                              : TextButton(
                                  onPressed: controller.loadMore,
                                  child: const Text('Load more'),
                                ),
                        ),
                      );
                    }
                    final ApiObject obj = controller.items[index];
                    return ListTile(
                      title: Text(obj.name),
                      subtitle: Text('ID: ${obj.id ?? '-'}\n${ApiObject.prettyData(obj.data)}', maxLines: 2, overflow: TextOverflow.ellipsis),
                      onTap: () => Get.toNamed(Routes.detail, arguments: obj),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
