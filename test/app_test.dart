import 'package:employee_management/app.dart';
import 'package:employee_management/core/network/api_client.dart';
import 'package:employee_management/core/ui/material.dart';
import 'package:employee_management/features/employees/views/widgets/employee_card.dart';
import 'package:employee_management/features/employees/views/widgets/employee_table.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'support/fake_api.dart';

void main() {
  tearDown(Get.reset);

  Future<void> openApp(
    WidgetTester tester,
    FakeApi api, {
    Size size = const Size(390, 844),
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    addTearDown(tester.view.reset);
    Get.put<ApiClient>(api.client);
    await tester.pumpWidget(const EmployeeManagementApp());
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  testWidgets('uses cards on narrow and a table on wide screens', (
    tester,
  ) async {
    await openApp(tester, FakeApi());
    expect(find.byType(EmployeeCard), findsNWidgets(2));

    for (final width in [800.0, 1280.0]) {
      tester.view.physicalSize = Size(width, 800);
      await tester.pumpAndSettle();
      expect(find.byType(EmployeeTable), findsOneWidget);
    }
  });

  testWidgets('long values do not overflow either layout', (tester) async {
    final api = FakeApi([
      {
        'id': '1',
        'name': 'A very long employee name ' * 3,
        'email': '${'long' * 20}@example.com',
        'department': 'A very long department name ' * 3,
        'status': 'inactive',
      },
    ]);
    await openApp(tester, api, size: const Size(320, 568));
    expect(find.byType(EmployeeCard), findsOneWidget);

    tester.view.physicalSize = const Size(800, 600);
    await tester.pumpAndSettle();
    expect(find.byType(EmployeeTable), findsOneWidget);
  });

  testWidgets('shows the empty state', (tester) async {
    await openApp(tester, FakeApi([]));
    expect(find.text('No employees yet'), findsOneWidget);
  });

  testWidgets('shows an error and recovers on retry', (tester) async {
    final api = FakeApi()..failing = true;
    await openApp(tester, api);
    expect(find.text('Something went wrong'), findsOneWidget);

    api.failing = false;
    await tap(tester, find.text('Try again'));
    expect(find.text('Sara Ali'), findsOneWidget);
  });

  testWidgets('searches, then clears the filters', (tester) async {
    await openApp(tester, FakeApi());
    await tester.enterText(find.byType(TextField), 'nobody');
    await tester.pumpAndSettle();
    expect(find.text('No matching employees'), findsOneWidget);

    await tap(tester, find.text('Clear filters'));
    expect(find.byType(EmployeeCard), findsNWidgets(2));
  });

  testWidgets('validates, then adds an employee', (tester) async {
    final api = FakeApi();
    await openApp(tester, api);
    await tap(tester, find.text('Add employee'));

    await tap(tester, find.text('Save'));
    expect(find.text('This field is required'), findsNWidgets(3));

    await tester.enterText(field('Name'), 'Mona Adel');
    await tester.enterText(field('Email'), 'mona');
    await tap(tester, find.text('Save'));
    expect(find.text('Enter a valid email'), findsOneWidget);

    await tester.enterText(field('Email'), 'mona@example.com');
    await tap(tester, find.byType(DropdownButtonFormField<String>));
    await tap(tester, find.text('Sales').last);
    await tap(tester, find.text('Save'));

    expect(api.employees.last['department'], 'Sales');
    expect(find.text('Mona Adel'), findsOneWidget);
  });

  testWidgets('edits from details, updating both screens', (tester) async {
    await openApp(tester, FakeApi());
    await tap(tester, find.text('Sara Ali'));
    expect(find.text('Employee details'), findsOneWidget);

    await tap(tester, find.text('Edit'));
    expect(find.text('Edit employee'), findsOneWidget);
    await tester.enterText(field('Name'), 'Sara Samy');
    await tap(tester, find.text('Save'));

    expect(find.text('Employee details'), findsOneWidget);
    expect(find.text('Sara Samy'), findsOneWidget);

    await tap(tester, find.byType(BackButton));
    expect(find.text('Sara Samy'), findsOneWidget);
    expect(find.text('Sara Ali'), findsNothing);
  });

  testWidgets('deletes only after confirmation', (tester) async {
    final api = FakeApi();
    await openApp(tester, api);

    await tap(tester, find.byTooltip('Delete').first);
    await tap(tester, find.text('Cancel'));
    expect(api.employees, hasLength(2));

    await tap(tester, find.byTooltip('Delete').first);
    await tap(tester, find.widgetWithText(FilledButton, 'Delete'));
    expect(api.employees, hasLength(1));
    expect(find.text('Sara Ali'), findsNothing);
  });

  testWidgets('deleting from details returns to the list', (tester) async {
    await openApp(tester, FakeApi());
    await tap(tester, find.text('Sara Ali'));
    await tap(tester, find.text('Delete'));
    await tap(tester, find.widgetWithText(FilledButton, 'Delete').last);

    expect(find.text('Employees'), findsOneWidget);
    expect(find.text('Sara Ali'), findsNothing);
  });
}
