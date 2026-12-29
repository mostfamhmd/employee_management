import 'package:get/get.dart';

import '../controllers/employee_form_controller.dart';
import 'employee_data_binding.dart';

class EmployeeFormBinding extends Bindings {
  @override
  void dependencies() {
    EmployeeDataBinding().dependencies();
    Get.lazyPut(() => EmployeeFormController(Get.find(), Get.parameters['id']));
  }
}
