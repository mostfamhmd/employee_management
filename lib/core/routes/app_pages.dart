import 'package:get/get.dart';

import '../../features/employees/bindings/employee_details_binding.dart';
import '../../features/employees/bindings/employee_form_binding.dart';
import '../../features/employees/bindings/employees_binding.dart';
import '../../features/employees/views/employee_details_view.dart';
import '../../features/employees/views/employee_form_view.dart';
import '../../features/employees/views/employees_view.dart';
import 'app_routes.dart';

/// Links each route to its view and the binding that creates its dependencies.
abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.employees,
      page: () => const EmployeesView(),
      binding: EmployeesBinding(),
    ),
    // Must stay above employeeDetails, or "new" would be matched as an :id.
    GetPage(
      name: AppRoutes.employeeCreate,
      page: () => const EmployeeFormView(),
      binding: EmployeeFormBinding(),
    ),
    GetPage(
      name: AppRoutes.employeeDetails,
      page: () => const EmployeeDetailsView(),
      binding: EmployeeDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.employeeEdit,
      page: () => const EmployeeFormView(),
      binding: EmployeeFormBinding(),
    ),
  ];
}
