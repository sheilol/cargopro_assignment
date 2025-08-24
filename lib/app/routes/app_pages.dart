import 'package:get/get.dart';
import '../views/auth_view.dart';
import '../views/home_view.dart';
import '../views/object_detail_view.dart';
import '../views/object_form_view.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = Routes.auth;

  static final routes = <GetPage<dynamic>>[
    GetPage(name: Routes.auth, page: () => const AuthView()),
    GetPage(name: Routes.home, page: () => const HomeView()),
    GetPage(name: Routes.detail, page: () => const ObjectDetailView()),
    GetPage(name: Routes.form, page: () => const ObjectFormView()),
  ];
}
