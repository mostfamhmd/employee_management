/// Single entry point for Material widgets.
///
/// GetX 4 builds `GetMaterialApp` on Flutter's bundled Material library, whose
/// types are not interchangeable with the newer `material_ui` package. Once
/// GetX migrates, this export is the only line that has to change.
library;

// ignore: deprecated_member_use
export 'package:flutter/material.dart';
