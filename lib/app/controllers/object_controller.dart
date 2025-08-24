import 'dart:convert';
import 'package:get/get.dart';
import '../models/object_model.dart';
import '../services/api_service.dart';

class ObjectController extends GetxController {
  final ApiService _api = Get.find<ApiService>();

  final RxList<ApiObject> items = <ApiObject>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;
  final RxString error = ''.obs;

  int _page = 1;
  final int _limit = 20;
  bool _hasMore = true;

  @override
  void onInit() {
    super.onInit();
    fetchFirstPage();
  }

  Future<void> fetchFirstPage() async {
    items.clear();
    _page = 1;
    _hasMore = true;
    await _fetch(pageReset: true);
  }

  Future<void> loadMore() async {
    if (!_hasMore || isMoreLoading.value) return;
    _page++;
    await _fetch();
  }

  Future<void> _fetch({bool pageReset = false}) async {
    (pageReset ? isLoading : isMoreLoading).value = true;
    error.value = '';
    try {
      final data = await _api.fetchObjects(page: _page, limit: _limit);
      if (data.isEmpty) {
        _hasMore = false;
      } else {
        items.addAll(data);
        if (data.length < _limit) _hasMore = false;
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar('Load failed', error.value);
    } finally {
      (pageReset ? isLoading : isMoreLoading).value = false;
    }
  }

  Future<ApiObject?> create(ApiObject obj) async {
    try {
      final created = await _api.createObject(obj);
      items.insert(0, created);
      return created;
    } catch (e) {
      Get.snackbar('Create failed', e.toString());
      return null;
    }
  }

  Future<ApiObject?> updateObject(ApiObject obj) async {
    try {
      final updated = await _api.updateObject(obj);
      final idx = items.indexWhere((e) => e.id == updated.id);
      if (idx != -1) items[idx] = updated;
      return updated;
    } catch (e) {
      Get.snackbar('Update failed', e.toString());
      return null;
    }
  }

  Future<void> delete(ApiObject obj) async {
    final idx = items.indexWhere((e) => e.id == obj.id);
    if (idx == -1) return;
    final backup = items[idx];
    items.removeAt(idx);
    try {
      await _api.deleteObject(backup.id!);
      Get.snackbar('Deleted', 'Object ${backup.id} deleted');
    } catch (e) {
      items.insert(idx, backup);
      Get.snackbar('Delete failed', e.toString());
    }
  }

  Map<String, dynamic>? tryParseJson(String input) {
    try {
      final decoded = json.decode(input);
      if (decoded is Map<String, dynamic>) return decoded;
      return null;
    } catch (_) {
      return null;
    }
  }
}
