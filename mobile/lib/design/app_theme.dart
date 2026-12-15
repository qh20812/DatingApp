import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final colorScheme = const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.textOnPrimary,
      secondary: AppColors.primary,
      onSecondary: AppColors.textOnPrimary,
      error: AppColors.danger,
      onError: AppColors.textOnPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.text,
    ).copyWith(
      outline: AppColors.border,
      outlineVariant: AppColors.borderStrong,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.bgSubtle,
      surfaceContainer: AppColors.bgSubtle,
      onSurfaceVariant: AppColors.textMuted,
    );

    final textTheme = TextTheme(
      displayLarge: TextStyle(
        fontSize: AppTypography.sizeDisplay,
        fontWeight: AppTypography.bold,
        height: AppTypography.lineHeightTight,
        letterSpacing: AppTypography.sizeDisplay * AppTypography.trackingTight,
        color: AppColors.text,
      ),
      headlineMedium: TextStyle(
        fontSize: AppTypography.sizeXxl,
        fontWeight: AppTypography.semibold,
        height: AppTypography.lineHeightTight,
        letterSpacing: AppTypography.sizeXxl * AppTypography.trackingTight,
        color: AppColors.text,
      ),
      titleLarge: TextStyle(
        fontSize: AppTypography.sizeXl,
        fontWeight: AppTypography.semibold,
        height: AppTypography.lineHeightTight,
        letterSpacing: AppTypography.sizeXl * AppTypography.trackingTight,
        color: AppColors.text,
      ),
      titleMedium: TextStyle(
        fontSize: AppTypography.sizeLg,
        fontWeight: AppTypography.semibold,
        height: AppTypography.lineHeightNormal,
        letterSpacing: AppTypography.sizeLg * AppTypography.trackingTight,
        color: AppColors.text,
      ),
      bodyLarge: const TextStyle(
        fontSize: AppTypography.sizeMd,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightNormal,
        letterSpacing: AppTypography.trackingNormal,
        color: AppColors.text,
      ),
      bodyMedium: const TextStyle(
        fontSize: AppTypography.sizeSm,
        fontWeight: AppTypography.regular,
        height: AppTypography.lineHeightNormal,
        letterSpacing: AppTypography.trackingNormal,
        color: AppColors.textMuted,
      ),
      labelLarge: TextStyle(
        fontSize: AppTypography.sizeSm,
        fontWeight: AppTypography.semibold,
        height: AppTypography.lineHeightNormal,
        letterSpacing: AppTypography.sizeSm * AppTypography.trackingTight,
        color: AppColors.textOnPrimary,
      ),
      labelSmall: TextStyle(
        fontSize: AppTypography.sizeCaption,
        fontWeight: AppTypography.medium,
        height: AppTypography.lineHeightNormal,
        letterSpacing: AppTypography.sizeCaption * AppTypography.trackingWide,
        color: AppColors.textMuted,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.bg,
      textTheme: textTheme,
      dividerColor: AppColors.border,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          side: const BorderSide(color: AppColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          disabledBackgroundColor: AppColors.neutral200,
          disabledForegroundColor: AppColors.neutral500,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text,
          side: const BorderSide(color: AppColors.borderStrong),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge?.copyWith(color: AppColors.text),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: AppGlass.thinFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: const BorderSide(color: AppGlass.thinBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: const BorderSide(color: AppGlass.thinBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
        hintStyle: const TextStyle(color: AppColors.textMuted),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
      ),
    );
  }
}
