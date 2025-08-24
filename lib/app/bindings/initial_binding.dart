import 'package:get/get.dart';
import '../services/api_service.dart';
import '../controllers/auth_controller.dart';
import '../controllers/object_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiService>(ApiService());
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<ObjectController>(ObjectController());
  }
}
