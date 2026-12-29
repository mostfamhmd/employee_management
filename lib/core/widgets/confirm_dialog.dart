import 'package:get/get.dart';

import '../ui/material.dart';

/// Asks before a destructive action. [show] returns true only on confirm.
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    super.key,
  });

  final String title;
  final String message;
  final String confirmLabel;

  static Future<bool> show({
    required String title,
    required String message,
    required String confirmLabel,
  }) async =>
      await Get.dialog<bool>(
        ConfirmDialog(
          title: title,
          message: message,
          confirmLabel: confirmLabel,
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          onPressed: () => Get.back(result: true),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
