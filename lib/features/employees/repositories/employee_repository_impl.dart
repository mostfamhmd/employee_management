import '../models/employee.dart';
import '../services/employee_service.dart';
import 'employee_repository.dart';

/// Converts between the service's JSON and [Employee] models.
class EmployeeRepositoryImpl implements EmployeeRepository {
  const EmployeeRepositoryImpl(this._service);

  final EmployeeService _service;

  @override
  Future<List<Employee>> getEmployees() async {
    final items = await _service.fetchAll();
    return items.cast<Map<String, dynamic>>().map(Employee.fromJson).toList();
  }

  @override
  Future<Employee> getEmployee(String id) async =>
      Employee.fromJson(await _service.fetchById(id));

  @override
  Future<Employee> createEmployee(Employee employee) async =>
      Employee.fromJson(await _service.create(employee.toJson()));

  @override
  Future<Employee> updateEmployee(String id, Employee employee) async =>
      Employee.fromJson(await _service.update(id, employee.toJson()));

  @override
  Future<void> deleteEmployee(String id) => _service.delete(id);
}
