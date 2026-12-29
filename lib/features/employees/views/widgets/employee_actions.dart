import '../../../../core/ui/material.dart';

/// What can be done with one employee in the list.
typedef EmployeeActions = ({
  VoidCallback onOpen,
  VoidCallback onEdit,
  VoidCallback onDelete,
});

class EmployeeActionButtons extends StatelessWidget {
  const EmployeeActionButtons({required this.actions, super.key});

  final EmployeeActions actions;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: 'Edit',
        icon: const Icon(Icons.edit_outlined),
        onPressed: actions.onEdit,
      ),
      IconButton(
        tooltip: 'Delete',
        icon: const Icon(Icons.delete_outline),
        color: Theme.of(context).colorScheme.error,
        onPressed: actions.onDelete,
      ),
    ],
  );
}
