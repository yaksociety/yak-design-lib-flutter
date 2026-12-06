import 'package:flutter/material.dart';

import '../../theme/yak_theme_extension.dart';
import '../../tokens/generated/dimensions.dart';
import '../../tokens/generated/radii.dart';
import '../../tokens/generated/semantic_colors.dart';
import '../../tokens/generated/text_styles.dart';

/// Semantic badge color styles (Supernova: Badge).
enum YakBadgeVariant {
  primary,
  gray,
  success,
  warning,
  danger,

  /// Dark fill / on-dark label (Training-Type Basic).
  dark,

  /// Solid primary-main fill (Training-Type SPR).
  highlight,

  /// Base-third fill (Training-Type Knowledge).
  subtle,
}

/// Badge density (Supernova Badge size).
enum YakBadgeSize {
  /// Legacy compact pill (existing call sites).
  md,

  /// Figma Badge size xs — pad 2/6, gap 4, XXS regular, square-outside radius.
  xs,
}

/// Compact status label (Supernova: Badge).
class YakBadge extends StatelessWidget {
  const YakBadge({
    super.key,
    required this.label,
    this.variant = YakBadgeVariant.primary,
    this.outlined = false,
    this.size = YakBadgeSize.md,
    this.leading,
  });

  final String label;
  final YakBadgeVariant variant;
  final bool outlined;
  final YakBadgeSize size;
  final IconData? leading;

  @override
  Widget build(BuildContext context) {
    final yakTheme = context.yakTheme;
    final (surface, color, stroke) = _resolveColors(context.yakColors);
    final isXs = size == YakBadgeSize.xs;
    final radius = isXs
        ? AppRadii.roundnessSquareOutside
        : yakTheme.radiusLg;
    final horizontal = isXs
        ? AppDimensions.mainSystemNum6
        : yakTheme.spacingSm;
    final vertical = isXs
        ? AppDimensions.mainSystemNum2
        : yakTheme.spacingXs;
    final gap = isXs ? AppDimensions.mainSystemNum4 : yakTheme.spacingXs / 2;
    final textStyle = isXs
        ? AppTextStyles.textXXSRegular.copyWith(color: color, height: 1.2)
        : Theme.of(context).textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: outlined ? Colors.transparent : surface,
        borderRadius: BorderRadius.circular(radius),
        border: outlined ? Border.all(color: stroke) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              Icon(leading, size: isXs ? 12 : 14, color: color),
              SizedBox(width: gap),
            ],
            Text(label, style: textStyle),
          ],
        ),
      ),
    );
  }

  (Color surface, Color foreground, Color stroke) _resolveColors(
    YakSemanticColors colors,
  ) {
    return switch (variant) {
      YakBadgeVariant.primary => (
        colors.backgroundPrimarySecond,
        colors.textIconsPrimary,
        colors.strokePrimary,
      ),
      YakBadgeVariant.gray => (
        colors.backgroundBaseSecond,
        colors.textIconsBaseSecond,
        colors.strokeBase,
      ),
      YakBadgeVariant.success => (
        colors.backgroundSuccessSecond,
        colors.textIconsSuccess,
        colors.strokeSuccess,
      ),
      YakBadgeVariant.warning => (
        colors.backgroundWarningSecond,
        colors.textIconsWarning,
        colors.strokeWarning,
      ),
      YakBadgeVariant.danger => (
        colors.backgroundDangerSecond,
        colors.textIconsDanger,
        colors.strokeDanger,
      ),
      YakBadgeVariant.dark => (
        colors.backgroundBaseDarkSecond,
        colors.textIconsOnDark,
        colors.strokeBaseDark,
      ),
      YakBadgeVariant.highlight => (
        colors.backgroundPrimaryMain,
        colors.textIconsBaseMain,
        colors.strokePrimary,
      ),
      YakBadgeVariant.subtle => (
        colors.backgroundBaseThird,
        colors.textIconsBaseMain,
        colors.strokeBase,
      ),
    };
  }
}
