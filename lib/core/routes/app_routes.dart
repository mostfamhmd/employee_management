abstract final class AppRoutes {
  static const employees = '/employees';
  static const employeeCreate = '/employees/new';
  static const employeeDetails = '/employees/:id';
  static const employeeEdit = '/employees/:id/edit';

  static String employeeDetailsPath(String id) => '/employees/$id';
  static String employeeEditPath(String id) => '/employees/$id/edit';
}
