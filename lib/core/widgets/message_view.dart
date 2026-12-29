import '../ui/material.dart';

/// Centered icon, text and optional action, for error and empty states.
class MessageView extends StatelessWidget {
  const MessageView({
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  /// The standard error state.
  const MessageView.error({
    required String this.message,
    required VoidCallback onRetry,
    super.key,
  }) : icon = Icons.cloud_off_outlined,
       title = 'Something went wrong',
       actionLabel = 'Try again',
       onAction = onRetry;

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 12,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.outline),
            Text(title, style: theme.textTheme.titleMedium),
            if (message case final message?)
              Text(message, textAlign: TextAlign.center),
            if (actionLabel case final label?)
              FilledButton.tonal(onPressed: onAction, child: Text(label)),
          ],
        ),
      ),
    );
  }
}
