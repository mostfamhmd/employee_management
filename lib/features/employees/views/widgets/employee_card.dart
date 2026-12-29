import '../../../../core/ui/material.dart';
import '../../models/employee.dart';
import 'employee_actions.dart';
import 'employee_avatar.dart';
import 'status_badge.dart';

/// One employee in the mobile list.
class EmployeeCard extends StatelessWidget {
  const EmployeeCard({
    required this.employee,
    required this.actions,
    super.key,
  });

  final Employee employee;
  final EmployeeActions actions;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        onTap: actions.onOpen,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
          child: Row(
            spacing: 12,
            children: [
              EmployeeAvatar(name: employee.name),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(employee.name, style: textTheme.titleMedium),
                    Text(
                      employee.email,
                      style: textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(employee.department, style: textTheme.bodySmall),
                        StatusBadge(status: employee.status),
                      ],
                    ),
                  ],
                ),
              ),
              EmployeeActionButtons(actions: actions),
            ],
          ),
        ),
      ),
    );
  }
}
