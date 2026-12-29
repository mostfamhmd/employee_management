import 'package:get/get.dart';

import '../controllers/employee_details_controller.dart';
import 'employee_data_binding.dart';

class EmployeeDetailsBinding extends Bindings {
  @override
  void dependencies() {
    EmployeeDataBinding().dependencies();
    Get.lazyPut(
      () => EmployeeDetailsController(Get.find(), Get.parameters['id']!),
    );
  }
}
