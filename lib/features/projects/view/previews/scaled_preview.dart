import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// An app's screen drawn at its real size and shown at [scale]. In a bigger
/// window it stretches to fill it, like the app does; in a smaller one than
/// [minSize] it is cut
class ScaledPreview extends StatelessWidget {
  final double scale;
  final Size minSize;
  final Widget child;

  const ScaledPreview({
    required this.scale,
    required this.child,
    super.key,
    this.minSize = Size.zero,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: LayoutBuilder(
        builder: (context, box) => OverflowBox(
          alignment: Alignment.topLeft,
          minWidth: 0,
          minHeight: 0,
          maxWidth: double.infinity,
          maxHeight: double.infinity,
          child: Transform.scale(
            scale: scale,
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: math.max(minSize.width, box.maxWidth / scale),
              height: math.max(minSize.height, box.maxHeight / scale),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
