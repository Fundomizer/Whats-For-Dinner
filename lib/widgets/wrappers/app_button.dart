import 'package:flutter/material.dart';
import 'package:whatsfordinner/enums/widget_variants/app_button_variants.dart';

/// Button used throughout the whole application.
/// Has its own predefined design and look.
class AppButton extends StatelessWidget {
  /// Variant for the App button.
  /// Defaults to
  final AppButtonVariants variant;
  final Widget label;
  final VoidCallback? onPress;
  final double borderRadius;
  final Widget? icon;
  final EdgeInsets padding;

  /// Custom styling if need be.
  /// This merges the current style with the passed style
  final ButtonStyle? style;
  const AppButton({
    super.key,
    required this.label,
    this.onPress,
    this.icon,
    this.borderRadius = 10,
    this.variant = AppButtonVariants.outlined,
    this.padding = const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
    this.style,
  });

  @override
  Widget build(Object context) {
    switch (variant) {
      case AppButtonVariants.outlined:
        return OutlinedButton.icon(
          onPressed: onPress,
          label: label,
          icon: icon,
          style: OutlinedButton.styleFrom(
            padding: padding,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(borderRadius),
            ),
          ).merge(style),
        );
      case AppButtonVariants.filled:
        return FilledButton.icon(
          onPressed: onPress,
          label: label,
          icon: icon,
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(borderRadius),
            ),
          ).merge(style),
        );
      case AppButtonVariants.shapeless:
        return TextButton.icon(
          onPressed: onPress,
          label: label,
          icon: icon,
          style: style,
        );
    }
  }
}
