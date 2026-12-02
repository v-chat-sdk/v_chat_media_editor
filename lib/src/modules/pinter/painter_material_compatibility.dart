// Flutter Painter's text editor still requires an SDK Material ancestor.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy show Material, MaterialType;
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as modern;

/// Supplies legacy Material services to the Flutter Painter canvas.
class PainterMaterialCompatibility extends StatelessWidget {
  /// Wraps the canvas while Flutter Painter migrates its text editor.
  const PainterMaterialCompatibility({super.key, required this.child});

  /// The Flutter Painter canvas.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Flutter Painter's SDK TextField also resolves legacy Material localizations.
    // ignore: deprecated_member_use
    return modern.MaterialUiCompatibilityBridge(
      child: legacy.Material(
        type: legacy.MaterialType.transparency,
        child: child,
      ),
    );
  }
}
