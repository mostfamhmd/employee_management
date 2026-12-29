import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../models/employee.dart';
import '../models/employee_status.dart';
import '../repositories/employee_repository.dart';

/// Shared by add and edit: a null [employeeId] means a new employee.
class EmployeeFormController extends GetxController {
  EmployeeFormController(this._repository, this.employeeId);

  final EmployeeRepository _repository;
  final String? employeeId;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final department = RxnString();
  final status = EmployeeStatus.active.obs;

  final isLoading = false.obs;
  final isSaving = false.obs;
  final loadError = RxnString();

  bool get isEditing => employeeId != null;

  @override
  void onInit() {
    super.onInit();
    if (isEditing) loadEmployee();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }

  Future<void> loadEmployee() async {
    isLoading.value = true;
    loadError.value = null;
    try {
      final employee = await _repository.getEmployee(employeeId!);
      if (isClosed) return;
      nameController.text = employee.name;
      emailController.text = employee.email;
      department.value = employee.department;
      status.value = employee.status;
    } on ApiException catch (error) {
      loadError.value = error.message;
    } finally {
      isLoading.value = false;
    }
  }

  /// Call only after the form has been validated.
  /// Returns an error message, or null on success.
  Future<String?> save() async {
    final employee = Employee(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      department: department.value!,
      status: status.value,
    );
    isSaving.value = true;
    try {
      if (isEditing) {
        await _repository.updateEmployee(employeeId!, employee);
      } else {
        await _repository.createEmployee(employee);
      }
      return null;
    } on ApiException catch (error) {
      return error.message;
    } finally {
      isSaving.value = false;
    }
  }
}
