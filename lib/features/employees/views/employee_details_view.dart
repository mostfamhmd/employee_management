import 'package:get/get.dart';

import '../../../core/routes/app_navigation.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/ui/material.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/message_view.dart';
import '../controllers/employee_details_controller.dart';
import '../models/employee.dart';
import 'widgets/delete_employee.dart';
import 'widgets/employee_avatar.dart';
import 'widgets/status_badge.dart';

class EmployeeDetailsView extends GetView<EmployeeDetailsController> {
  const EmployeeDetailsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BackButton(onPressed: goBackOrHome),
      title: const Text('Employee details'),
    ),
    body: ContentWidth(
      maxWidth: 600,
      child: Obx(() {
        if (controller.errorMessage.value case final message?) {
          return MessageView.error(
            message: message,
            onRetry: controller.loadEmployee,
          );
        }
        final employee = controller.employee.value;
        if (employee == null) return const LoadingView();
        return _details(context, employee, controller.isDeleting.value);
      }),
    ),
  );

  Widget _details(BuildContext context, Employee employee, bool isDeleting) =>
      SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                EmployeeAvatar(name: employee.name, radius: 40),
                const SizedBox(height: 16),
                Text(
                  employee.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                StatusBadge(status: employee.status),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('Email'),
                  subtitle: SelectableText(employee.email),
                ),
                ListTile(
                  leading: const Icon(Icons.business_outlined),
                  title: const Text('Department'),
                  subtitle: Text(employee.department),
                ),
                const SizedBox(height: 16),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: isDeleting
                            ? null
                            : () => _delete(context, employee),
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Delete'),
                      ),
                    ),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: isDeleting ? null : _edit,
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

  Future<void> _edit() async {
    await Get.toNamed<void>(AppRoutes.employeeEditPath(controller.employeeId));
    if (!controller.isClosed) await controller.loadEmployee();
  }

  Future<void> _delete(BuildContext context, Employee employee) async {
    final deleted = await confirmAndDelete(
      context,
      employee,
      controller.deleteEmployee,
    );
    if (deleted && !controller.isClosed) goBackOrHome();
  }
}
