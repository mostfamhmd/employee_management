import '../models/employee.dart';

/// What controllers depend on. They never see JSON, URLs or HTTP.
abstract interface class EmployeeRepository {
  Future<List<Employee>> getEmployees();
  Future<Employee> getEmployee(String id);
  Future<Employee> createEmployee(Employee employee);
  Future<Employee> updateEmployee(String id, Employee employee);
  Future<void> deleteEmployee(String id);
}
