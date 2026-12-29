import '../../../../core/ui/material.dart';

class EmployeeAvatar extends StatelessWidget {
  const EmployeeAvatar({required this.name, this.radius = 20, super.key});

  final String name;
  final double radius;

  String get _initials => name
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
      child: Text(_initials, style: TextStyle(fontSize: radius * 0.7)),
    );
  }
}
