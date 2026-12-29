import '../ui/material.dart';

/// Centers content, stops it from stretching on wide screens, and keeps it
/// clear of a notch in landscape.
class ContentWidth extends StatelessWidget {
  const ContentWidth({required this.maxWidth, required this.child, super.key});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    ),
  );
}
