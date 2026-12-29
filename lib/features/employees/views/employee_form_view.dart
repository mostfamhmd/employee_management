import 'package:get/get.dart';

import '../../../core/routes/app_navigation.dart';
import '../../../core/ui/material.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/message_view.dart';
import '../controllers/employee_form_controller.dart';
import '../models/departments.dart';
import '../models/employee_status.dart';

/// Add and edit share this screen; see [EmployeeFormController.isEditing].
class EmployeeFormView extends GetView<EmployeeFormController> {
  const EmployeeFormView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BackButton(onPressed: goBackOrHome),
      title: Text(controller.isEditing ? 'Edit employee' : 'Add employee'),
    ),
    body: ContentWidth(
      maxWidth: 600,
      child: Obx(() {
        if (controller.isLoading.value) return const LoadingView();
        if (controller.loadError.value case final message?) {
          return MessageView.error(
            message: message,
            onRetry: controller.loadEmployee,
          );
        }
        return const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Card(
            child: Padding(padding: EdgeInsets.all(24), child: _EmployeeForm()),
          ),
        );
      }),
    ),
  );
}

class _EmployeeForm extends GetView<EmployeeFormController> {
  const _EmployeeForm();

  @override
  Widget build(BuildContext context) => Form(
    // The Builder gives the save button a context below the Form.
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          TextFormField(
            controller: controller.nameController,
            decoration: const InputDecoration(labelText: 'Name'),
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            validator: Validators.required,
          ),
          TextFormField(
            controller: controller.emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
            validator: Validators.email,
          ),
          DropdownButtonFormField<String>(
            isExpanded: true,
            initialValue: controller.department.value,
            decoration: const InputDecoration(labelText: 'Department'),
            items: [
              // An employee may have a department the list does not offer.
              for (final name in {...departments, ?controller.department.value})
                DropdownMenuItem(value: name, child: _optionText(name)),
            ],
            onChanged: (value) => controller.department.value = value,
            validator: Validators.required,
          ),
          DropdownButtonFormField<EmployeeStatus>(
            isExpanded: true,
            initialValue: controller.status.value,
            decoration: const InputDecoration(labelText: 'Status'),
            items: [
              for (final status in EmployeeStatus.values)
                DropdownMenuItem(
                  value: status,
                  child: _optionText(status.label),
                ),
            ],
            onChanged: (value) => controller.status.value = value!,
          ),
          Obx(
            () => FilledButton(
              onPressed: controller.isSaving.value
                  ? null
                  : () => _submit(context),
              child: Text(controller.isSaving.value ? 'Saving…' : 'Save'),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _optionText(String text) =>
      Text(text, overflow: TextOverflow.ellipsis);

  Future<void> _submit(BuildContext context) async {
    if (!Form.of(context).validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    final error = await controller.save();
    messenger.showSnackBar(SnackBar(content: Text(error ?? 'Employee saved')));
    // The user may have left the screen while the request was running.
    if (error == null && !controller.isClosed) goBackOrHome();
  }
}
