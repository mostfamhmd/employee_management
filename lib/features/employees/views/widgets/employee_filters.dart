import 'package:get/get.dart';

import '../../../../core/ui/material.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../../controllers/employees_controller.dart';
import '../../models/employee_status.dart';

/// Search box with department and status filters.
class EmployeeFilters extends GetView<EmployeesController> {
  const EmployeeFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final search = TextField(
      controller: controller.searchController,
      decoration: const InputDecoration(
        hintText: 'Search by name or email',
        prefixIcon: Icon(Icons.search),
      ),
    );
    final department = Obx(
      () => _FilterDropdown<String>(
        label: 'Department',
        value: controller.department.value,
        options: {
          for (final name in controller.availableDepartments) name: name,
        },
        onChanged: (value) => controller.department.value = value,
      ),
    );
    final status = Obx(
      () => _FilterDropdown<EmployeeStatus>(
        label: 'Status',
        value: controller.status.value,
        options: {
          for (final status in EmployeeStatus.values) status: status.label,
        },
        onChanged: (value) => controller.status.value = value,
      ),
    );

    return ResponsiveLayout(
      mobile: (_) => Column(
        spacing: 12,
        children: [
          search,
          Row(
            spacing: 12,
            children: [
              Expanded(child: department),
              Expanded(child: status),
            ],
          ),
        ],
      ),
      desktop: (_) => Row(
        spacing: 12,
        children: [
          Expanded(flex: 2, child: search),
          Expanded(child: department),
          Expanded(child: status),
        ],
      ),
    );
  }
}

/// Dropdown whose first entry, "All", clears the filter.
class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final T? value;
  final Map<T, String> options;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: InputDecoration(
      labelText: label,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<T?>(
        value: value,
        isExpanded: true,
        items: [
          DropdownMenuItem<T?>(child: const Text('All')),
          for (final MapEntry(:key, value: text) in options.entries)
            DropdownMenuItem<T?>(
              value: key,
              child: Text(text, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: onChanged,
      ),
    ),
  );
}
