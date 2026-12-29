import 'package:employee_management/app.dart';
import 'package:employee_management/core/network/api_client.dart';
import 'package:employee_management/core/routes/app_routes.dart';
import 'package:employee_management/core/ui/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'support/fake_api.dart';

/// Any overflow fails a widget test, so opening every screen is the check.
void main() {
  tearDown(Get.reset);

  const sizes = {
    'small phone': Size(320, 568),
    'phone': Size(390, 844),
    'phone landscape': Size(667, 375),
    'large phone landscape': Size(932, 430),
    'tablet': Size(768, 1024),
    'tablet landscape': Size(1024, 768),
    'desktop': Size(1920, 1080),
  };

  for (final MapEntry(key: name, value: size) in sizes.entries) {
    for (final textScale in [1.0, 2.0]) {
      testWidgets('every screen fits: $name, text x$textScale', (tester) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = size;
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        Get.put<ApiClient>(FakeApi().client);
        await tester.pumpWidget(const EmployeeManagementApp());
        await tester.pumpAndSettle();

        // The keyboard takes most of the height, above all in landscape.
        tester.view.viewInsets = FakeViewPadding(bottom: size.height * 0.55);
        await tester.pumpAndSettle();
        expect(find.byType(FloatingActionButton), findsNothing);
        tester.view.resetViewInsets();
        await tester.pumpAndSettle();
        expect(find.byType(FloatingActionButton), findsOneWidget);

        for (final route in [
          AppRoutes.employeeDetailsPath('1'),
          AppRoutes.employeeCreate,
          AppRoutes.employeeEditPath('1'),
        ]) {
          Get.toNamed<void>(route);
          await tester.pumpAndSettle();
          Get.back<void>();
          await tester.pumpAndSettle();
        }
      });
    }
  }
}
