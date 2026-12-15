import 'package:material_ui/material_ui.dart';

import '../tokens.dart';
import 'glass_container.dart';

enum GlassButtonVariant { primary, secondary, ghost }

class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = GlassButtonVariant.primary,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final GlassButtonVariant variant;
  final Widget? icon;

  ButtonStyle get _primaryStyle => FilledButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.textOnPrimary,
    disabledBackgroundColor: AppColors.neutral200,
    disabledForegroundColor: AppColors.neutral500,
    minimumSize: const Size(0, 44),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
    shape: const StadiumBorder(),
    textStyle: TextStyle(
      fontSize: AppTypography.sizeMd,
      fontWeight: AppTypography.semibold,
      letterSpacing: AppTypography.sizeMd * AppTypography.trackingTight,
    ),
  );

  ButtonStyle get _secondaryStyle => TextButton.styleFrom(
    foregroundColor: AppColors.text,
    disabledForegroundColor: AppColors.neutral400,
    minimumSize: const Size(0, 44),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
    shape: const StadiumBorder(),
    textStyle: TextStyle(
      fontSize: AppTypography.sizeMd,
      fontWeight: AppTypography.semibold,
      letterSpacing: AppTypography.sizeMd * AppTypography.trackingTight,
    ),
  );

  ButtonStyle get _ghostStyle => TextButton.styleFrom(
    foregroundColor: AppColors.text,
    disabledForegroundColor: AppColors.neutral400,
    minimumSize: const Size(0, 44),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    shape: const StadiumBorder(),
    textStyle: TextStyle(
      fontSize: AppTypography.sizeMd,
      fontWeight: AppTypography.semibold,
      letterSpacing: AppTypography.sizeMd * AppTypography.trackingTight,
    ),
  );

  Widget _content() {
    if (icon == null) return Text(label);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon!,
        const SizedBox(width: AppSpacing.sm),
        Text(label),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case GlassButtonVariant.primary:
        return FilledButton(
          onPressed: onPressed,
          style: _primaryStyle,
          child: _content(),
        );
      case GlassButtonVariant.secondary:
        return GlassContainer(
          variant: GlassVariant.thin,
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: TextButton(
            onPressed: onPressed,
            style: _secondaryStyle,
            child: _content(),
          ),
        );
      case GlassButtonVariant.ghost:
        return TextButton(
          onPressed: onPressed,
          style: _ghostStyle,
          child: _content(),
        );
    }
  }
}
