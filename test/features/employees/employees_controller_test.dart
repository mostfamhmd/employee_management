import 'package:employee_management/features/employees/controllers/employees_controller.dart';
import 'package:employee_management/features/employees/models/employee_status.dart';
import 'package:employee_management/features/employees/repositories/employee_repository_impl.dart';
import 'package:employee_management/features/employees/services/employee_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_api.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeApi api;
  late EmployeesController controller;

  setUp(() async {
    api = FakeApi();
    controller = EmployeesController(
      EmployeeRepositoryImpl(EmployeeService(api.client)),
    );
    await controller.loadEmployees();
  });

  List<String> names() =>
      controller.filteredEmployees.map((employee) => employee.name).toList();

  test('search matches name or email, ignoring case', () {
    controller.searchQuery.value = 'SARA';
    expect(names(), ['Sara Ali']);

    controller.searchQuery.value = 'omar@';
    expect(names(), ['Omar Hassan']);
  });

  test('filters combine, and can be cleared', () {
    controller.department.value = 'Finance';
    expect(names(), ['Sara Ali']);

    controller.status.value = EmployeeStatus.inactive;
    expect(names(), isEmpty);

    controller.clearFilters();
    expect(names(), hasLength(2));
  });

  test('deleting the last one of a department resets that filter', () async {
    controller.department.value = 'Finance';

    expect(await controller.deleteEmployee('1'), isNull);

    expect(controller.department.value, isNull);
    expect(names(), ['Omar Hassan']);
  });

  test('a failed delete keeps the employee and reports the error', () async {
    api.failing = true;

    expect(await controller.deleteEmployee('1'), isNotNull);
    expect(controller.employees, hasLength(2));
  });
}
