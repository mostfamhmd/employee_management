import '../../../../core/ui/material.dart';
import '../../models/employee_status.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.status, super.key});

  final EmployeeStatus status;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (status) {
      EmployeeStatus.active => (
        const Color(0xFFDDF4E4),
        const Color(0xFF17603A),
      ),
      EmployeeStatus.inactive => (
        const Color(0xFFE8E9EE),
        const Color(0xFF4A4D5A),
      ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Text(
          status.label,
          style: TextStyle(
            color: foreground,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
