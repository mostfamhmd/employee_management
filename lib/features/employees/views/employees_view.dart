import 'package:get/get.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/ui/material.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/message_view.dart';
import '../controllers/employees_controller.dart';
import '../models/employee.dart';
import 'widgets/delete_employee.dart';
import 'widgets/employee_actions.dart';
import 'widgets/employee_card.dart';
import 'widgets/employee_filters.dart';
import 'widgets/employee_table.dart';

class EmployeesView extends GetView<EmployeesController> {
  const EmployeesView({super.key});

  /// Narrower than this, the table's columns get too tight to read.
  static const _tableBreakpoint = 760.0;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Employees')),
    // Hidden while typing: in landscape it would cover the filters.
    floatingActionButton: MediaQuery.viewInsetsOf(context).bottom > 0
        ? null
        : FloatingActionButton.extended(
            onPressed: () => _open(AppRoutes.employeeCreate),
            icon: const Icon(Icons.add),
            label: const Text('Add employee'),
          ),
    body: ContentWidth(
      maxWidth: 1100,
      child: Obx(() {
        if (controller.isLoading.value) return const LoadingView();
        if (controller.errorMessage.value case final message?) {
          return MessageView.error(
            message: message,
            onRetry: controller.loadEmployees,
          );
        }
        if (controller.employees.isEmpty) {
          return const MessageView(
            icon: Icons.group_outlined,
            title: 'No employees yet',
            message: 'Add your first employee to get started.',
          );
        }
        // The filters scroll with the results: in landscape with the keyboard
        // open there is no room to keep them fixed.
        return CustomScrollView(
          slivers: [
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
              sliver: SliverToBoxAdapter(child: EmployeeFilters()),
            ),
            _results(context, controller.filteredEmployees),
          ],
        );
      }),
    ),
  );

  Widget _results(BuildContext context, List<Employee> employees) {
    if (employees.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: MessageView(
          icon: Icons.search_off,
          title: 'No matching employees',
          actionLabel: 'Clear filters',
          onAction: controller.clearFilters,
        ),
      );
    }

    return SliverPadding(
      // The bottom space keeps the last row clear of the floating button.
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) =>
            constraints.crossAxisExtent < _tableBreakpoint
            ? SliverList.separated(
                itemCount: employees.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, index) => EmployeeCard(
                  employee: employees[index],
                  actions: _actions(context, employees[index]),
                ),
              )
            : SliverToBoxAdapter(
                child: EmployeeTable(
                  employees: employees,
                  actionsFor: (employee) => _actions(context, employee),
                ),
              ),
      ),
    );
  }

  EmployeeActions _actions(BuildContext context, Employee employee) {
    final id = employee.id!;
    return (
      onOpen: () => _open(AppRoutes.employeeDetailsPath(id)),
      onEdit: () => _open(AppRoutes.employeeEditPath(id)),
      onDelete: () => confirmAndDelete(
        context,
        employee,
        () => controller.deleteEmployee(id),
      ),
    );
  }

  /// Other screens may change the data, so the list refreshes on return.
  Future<void> _open(String route) async {
    await Get.toNamed<void>(route);
    if (!controller.isClosed) await controller.loadEmployees(silent: true);
  }
}
