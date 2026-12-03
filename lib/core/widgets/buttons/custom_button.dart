import 'package:flutter/material.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/widgets/custom_ink_well.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    super.key,
    required this.onPressed,
    required this.title,
  });
  final String title;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3),
        backgroundColor: context.colors.primaryLight,
      ),
      child: Text(title),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    required this.onPressed,
    required this.title,
    required this.icon,
    this.alignment = .start,
    this.foregroundColor,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = AppSpacing.radiusRound,
    this.padding,
    this.iconSize = 22,
    this.style,
  });
  final String title;
  final double? iconSize;
  final TextStyle? style;
  final IconData icon;
  final Color? borderColor;
  final EdgeInsets? padding;
  final double borderRadius;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final IconAlignment alignment;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      borderRadius: borderRadius,
      splashColor: context.colors.surfaceVariant,
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            width: 0.8,
            color:
                borderColor ?? (foregroundColor ?? context.colors.textPrimary),
          ),
          color: backgroundColor ?? context.colors.surface,
        ),
        padding:
            padding ??
            const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),

        child: Row(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [
            if (alignment == .start) ...[
              Icon(icon, color: foregroundColor, size: iconSize),
              AppSpacing.w4,
              Text(
                "$title ",
                style:
                    style ??
                    context.text.bodyLarge?.copyWith(color: foregroundColor),
              ),
            ],
            if (alignment == .end) ...[
              Text(
                " $title",
                style:
                    style ??
                    context.text.bodyLarge?.copyWith(color: foregroundColor),
              ),
              AppSpacing.w4,
              Icon(icon, color: foregroundColor, size: iconSize),
            ],
          ],
        ),
      ),
    );
  }
}
