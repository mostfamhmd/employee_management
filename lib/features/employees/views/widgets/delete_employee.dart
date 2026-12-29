import '../../../../core/ui/material.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../models/employee.dart';

/// Confirms, runs [delete], and reports the outcome. Shared by the list and
/// the details screen. Returns true if the employee was deleted.
Future<bool> confirmAndDelete(
  BuildContext context,
  Employee employee,
  Future<String?> Function() delete,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await ConfirmDialog.show(
    title: 'Delete employee?',
    message: '${employee.name} will be permanently deleted.',
    confirmLabel: 'Delete',
  );
  if (!confirmed) return false;

  final error = await delete();
  messenger.showSnackBar(
    SnackBar(content: Text(error ?? '${employee.name} was deleted')),
  );
  return error == null;
}
