import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../models/employee.dart';
import '../repositories/employee_repository.dart';

/// State of a single employee's screen.
class EmployeeDetailsController extends GetxController {
  EmployeeDetailsController(this._repository, this.employeeId);

  final EmployeeRepository _repository;
  final String employeeId;

  final employee = Rxn<Employee>();
  final errorMessage = RxnString();
  final isDeleting = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadEmployee();
  }

  Future<void> loadEmployee() async {
    errorMessage.value = null;
    try {
      employee.value = await _repository.getEmployee(employeeId);
    } on ApiException catch (error) {
      errorMessage.value = error.message;
    }
  }

  /// Returns an error message, or null on success.
  Future<String?> deleteEmployee() async {
    isDeleting.value = true;
    try {
      await _repository.deleteEmployee(employeeId);
      return null;
    } on ApiException catch (error) {
      return error.message;
    } finally {
      isDeleting.value = false;
    }
  }
}
