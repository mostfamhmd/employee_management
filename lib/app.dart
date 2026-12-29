import 'package:get/get.dart';

import 'core/initial_binding.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/ui/material.dart';

class EmployeeManagementApp extends StatelessWidget {
  const EmployeeManagementApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    title: 'Employee Management',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    initialBinding: InitialBinding(),
    initialRoute: AppRoutes.employees,
    getPages: AppPages.pages,
  );
}
