import 'package:get/get.dart';

import 'app_routes.dart';

/// Goes back, or to the list when there is nothing to go back to. That happens
/// on web when a details or edit URL is opened directly.
void goBackOrHome() {
  if (Get.key.currentState?.canPop() ?? false) {
    Get.back<void>();
  } else {
    Get.offAllNamed<void>(AppRoutes.employees);
  }
}
