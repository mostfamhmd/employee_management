import 'package:get/get.dart';

import '../repositories/employee_repository.dart';
import '../repositories/employee_repository_impl.dart';
import '../services/employee_service.dart';

/// Data layer shared by every employee screen. `fenix` recreates an instance
/// on demand, so opening a details URL directly on web also works.
class EmployeeDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmployeeService(Get.find()), fenix: true);
    Get.lazyPut<EmployeeRepository>(
      () => EmployeeRepositoryImpl(Get.find()),
      fenix: true,
    );
  }
}
