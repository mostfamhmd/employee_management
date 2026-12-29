import '../ui/material.dart';

/// Picks a layout from the available width, not from the platform, so a narrow
/// browser window gets the mobile layout too.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.mobile,
    required this.desktop,
    super.key,
  });

  static const breakpoint = 800.0;

  final WidgetBuilder mobile;
  final WidgetBuilder desktop;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) =>
        constraints.maxWidth < breakpoint ? mobile(context) : desktop(context),
  );
}
