import 'package:get/get.dart';

import '../controllers/employees_controller.dart';
import 'employee_data_binding.dart';

class EmployeesBinding extends Bindings {
  @override
  void dependencies() {
    EmployeeDataBinding().dependencies();
    Get.lazyPut(() => EmployeesController(Get.find()));
  }
}
