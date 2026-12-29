import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../models/employee.dart';
import '../models/employee_status.dart';
import '../repositories/employee_repository.dart';

/// State and logic of the employees list.
class EmployeesController extends GetxController {
  EmployeesController(this._repository);

  final EmployeeRepository _repository;

  final employees = <Employee>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  final searchController = TextEditingController();
  final searchQuery = ''.obs;
  final department = RxnString();
  final status = Rxn<EmployeeStatus>();

  /// Departments that actually occur in the data, for the filter.
  List<String> get availableDepartments =>
      employees.map((employee) => employee.department).toSet().toList()..sort();

  bool get hasFilters =>
      searchQuery.value.trim().isNotEmpty ||
      department.value != null ||
      status.value != null;

  List<Employee> get filteredEmployees {
    final query = searchQuery.value.trim().toLowerCase();
    final selectedDepartment = department.value;
    final selectedStatus = status.value;
    return employees.where((employee) {
      final matchesQuery =
          employee.name.toLowerCase().contains(query) ||
          employee.email.toLowerCase().contains(query);
      return matchesQuery &&
          (selectedDepartment == null ||
              employee.department == selectedDepartment) &&
          (selectedStatus == null || employee.status == selectedStatus);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    searchController.addListener(
      () => searchQuery.value = searchController.text,
    );
    loadEmployees();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  /// With [silent], the current list stays visible while it is refreshed.
  Future<void> loadEmployees({bool silent = false}) async {
    isLoading.value = !silent;
    errorMessage.value = null;
    try {
      employees.assignAll(await _repository.getEmployees());
      _dropStaleDepartment();
    } on ApiException catch (error) {
      errorMessage.value = error.message;
    } finally {
      isLoading.value = false;
    }
  }

  /// Returns an error message, or null on success.
  Future<String?> deleteEmployee(String id) async {
    try {
      await _repository.deleteEmployee(id);
      employees.removeWhere((employee) => employee.id == id);
      _dropStaleDepartment();
      return null;
    } on ApiException catch (error) {
      return error.message;
    }
  }

  void clearFilters() {
    searchController.clear();
    department.value = null;
    status.value = null;
  }

  /// The filter must not keep a department that no longer has employees.
  void _dropStaleDepartment() {
    if (!availableDepartments.contains(department.value)) {
      department.value = null;
    }
  }
}
