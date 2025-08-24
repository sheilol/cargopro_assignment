import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:my_app/app/controllers/object_controller.dart';
import 'package:my_app/app/models/object_model.dart';
import 'package:my_app/app/services/api_service.dart';

class FakeApi extends ApiService {
  List<ApiObject> store = [];
  @override
  Future<ApiObject> createObject(ApiObject obj) async {
    final withId = ApiObject(id: (store.length + 1).toString(), name: obj.name, data: obj.data);
    store.insert(0, withId);
    return withId;
  }
  @override
  Future<List<ApiObject>> fetchObjects({int page = 1, int limit = 20}) async => store;
}

void main() {
  test('create inserts at top of list', () async {
    Get.reset();
    final fake = FakeApi();
    Get.put<ApiService>(fake);
    final c = ObjectController();

    await c.fetchFirstPage();
    expect(c.items.length, 0);

    final created = await c.create(ApiObject(name: 'Test', data: {'a': 1}));
    expect(created, isNotNull);
    expect(c.items.first.name, 'Test');
  });
}
