import '../ui/material.dart';

/// Centers content and stops it from stretching on wide screens.
class ContentWidth extends StatelessWidget {
  const ContentWidth({required this.maxWidth, required this.child, super.key});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
