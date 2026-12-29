import '../../../../core/ui/material.dart';
import '../../models/employee.dart';
import 'employee_actions.dart';
import 'employee_avatar.dart';
import 'status_badge.dart';

/// The employees list on wide screens.
class EmployeeTable extends StatelessWidget {
  const EmployeeTable({
    required this.employees,
    required this.actionsFor,
    super.key,
  });

  final List<Employee> employees;
  final EmployeeActions Function(Employee employee) actionsFor;

  @override
  Widget build(BuildContext context) => Card(
    child: SizedBox(
      width: double.infinity,
      child: DataTable(
        showCheckboxColumn: false,
        columnSpacing: 24,
        dataRowMinHeight: 60,
        dataRowMaxHeight: 60,
        columns: [
          _flexColumn('Name', 3),
          _flexColumn('Email', 3),
          _flexColumn('Department', 2),
          const DataColumn(label: Text('Status')),
          const DataColumn(label: Text('Actions')),
        ],
        rows: [for (final employee in employees) _row(employee)],
      ),
    ),
  );

  DataRow _row(Employee employee) {
    final actions = actionsFor(employee);
    return DataRow(
      onSelectChanged: (_) => actions.onOpen(),
      cells: [
        DataCell(
          Row(
            spacing: 12,
            children: [
              EmployeeAvatar(name: employee.name, radius: 18),
              Expanded(child: _text(employee.name)),
            ],
          ),
        ),
        DataCell(_text(employee.email)),
        DataCell(_text(employee.department)),
        DataCell(StatusBadge(status: employee.status)),
        DataCell(EmployeeActionButtons(actions: actions)),
      ],
    );
  }

  /// These columns share the free width, so long values are cut instead of
  /// overflowing.
  DataColumn _flexColumn(String title, double flex) => DataColumn(
    label: Expanded(child: _text(title)),
    columnWidth: FlexColumnWidth(flex),
  );

  Widget _text(String value) => Text(value, overflow: TextOverflow.ellipsis);
}
