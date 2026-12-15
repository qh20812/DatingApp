// GENERATED FILE - DO NOT EDIT.
// Source: design/tokens.json
// Run: node design/build-tokens.mjs

import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Palette
  static const Color neutral0 = Color(0xFFFFFFFF);
  static const Color neutral50 = Color(0xFFF7F7F8);
  static const Color neutral100 = Color(0xFFECECEF);
  static const Color neutral200 = Color(0xFFD9D9DE);
  static const Color neutral300 = Color(0xFFB8B8C0);
  static const Color neutral400 = Color(0xFF8D8D97);
  static const Color neutral500 = Color(0xFF6B6B75);
  static const Color neutral600 = Color(0xFF52525B);
  static const Color neutral700 = Color(0xFF3F3F46);
  static const Color neutral800 = Color(0xFF27272A);
  static const Color neutral900 = Color(0xFF18181B);
  static const Color neutral950 = Color(0xFF0A0A0A);
  static const Color primary50 = Color(0xFFFFF1F2);
  static const Color primary100 = Color(0xFFFFE4E6);
  static const Color primary500 = Color(0xFFE11D48);
  static const Color primary600 = Color(0xFFBE123C);
  static const Color primary700 = Color(0xFF9F1239);
  static const Color danger50 = Color(0xFFFEF2F2);
  static const Color danger500 = Color(0xFFDC2626);
  static const Color danger600 = Color(0xFFB91C1C);
  static const Color success50 = Color(0xFFF0FDF4);
  static const Color success500 = Color(0xFF16A34A);
  static const Color success600 = Color(0xFF15803D);

  // Semantic (light theme)
  static const Color bg = Color(0xFFFFFFFF);
  static const Color bgSubtle = Color(0xFFF7F7F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceRaised = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE4E4E7);
  static const Color borderStrong = Color(0xFFD4D4D8);
  static const Color text = Color(0xFF18181B);
  static const Color textMuted = Color(0xFF52525B);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFFE11D48);
  static const Color primaryHover = Color(0xFFBE123C);
  static const Color danger = Color(0xFFDC2626);
  static const Color dangerHover = Color(0xFFB91C1C);
  static const Color success = Color(0xFF16A34A);
  static const Color focusRing = Color(0xFFE11D48);
  static const Color bgGradientPink = Color(0x38F472B6);
  static const Color bgGradientViolet = Color(0x38A78BFA);
  static const Color bgGradientBlue = Color(0x2E60A5FA);
}

abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
}

abstract final class AppRadius {
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;
  static const double xl = 16.0;
  static const double xxl = 24.0;
  static const double xxxl = 28.0;
  static const double full = 9999.0;
}

abstract final class AppTypography {
  static const String fontFamily = 'Roboto';
  static const double sizeCaption = 11.0;
  static const double sizeXs = 12.0;
  static const double sizeSm = 14.0;
  static const double sizeMd = 16.0;
  static const double sizeLg = 18.0;
  static const double sizeXl = 22.0;
  static const double sizeXxl = 28.0;
  static const double sizeDisplay = 36.0;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const double lineHeightTight = 1.15;
  static const double lineHeightNormal = 1.45;
  static const double lineHeightRelaxed = 1.65;
  static const double trackingTight = -0.02;
  static const double trackingNormal = 0.0;
  static const double trackingWide = 0.03;
}

abstract final class AppShadows {
  static const List<BoxShadow> sm = <BoxShadow>[
    BoxShadow(offset: Offset(0, 1), blurRadius: 2.0, spreadRadius: 0.0, color: Color(0x1418181B)),
  ];
  static const List<BoxShadow> md = <BoxShadow>[
    BoxShadow(offset: Offset(0, 4), blurRadius: 12.0, spreadRadius: 0.0, color: Color(0x1A18181B)),
  ];
  static const List<BoxShadow> lg = <BoxShadow>[
    BoxShadow(offset: Offset(0, 12), blurRadius: 32.0, spreadRadius: 0.0, color: Color(0x2418181B)),
  ];
}

abstract final class AppGlass {
  static const double thinBlur = 12.0;
  static const double thinSaturate = 1.35;
  static const Color thinFill = Color(0x6BFFFFFF);
  static const Color thinBorder = Color(0x9EFFFFFF);
  static const Color thinHighlight = Color(0x8CFFFFFF);
  static const List<BoxShadow> thinShadow = AppShadows.sm;

  static const double regularBlur = 20.0;
  static const double regularSaturate = 1.5;
  static const Color regularFill = Color(0x8CFFFFFF);
  static const Color regularBorder = Color(0xB3FFFFFF);
  static const Color regularHighlight = Color(0xA6FFFFFF);
  static const List<BoxShadow> regularShadow = AppShadows.md;

  static const double thickBlur = 28.0;
  static const double thickSaturate = 1.4;
  static const Color thickFill = Color(0xD1FFFFFF);
  static const Color thickBorder = Color(0xD9FFFFFF);
  static const Color thickHighlight = Color(0xBFFFFFFF);
  static const List<BoxShadow> thickShadow = AppShadows.lg;
}

abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration normal = Duration(milliseconds: 200);
  static const Duration slow = Duration(milliseconds: 320);
  static const Curve standard = Cubic(0.2, 0.8, 0.2, 1.0);
  static const Curve spring = Cubic(0.34, 1.56, 0.64, 1.0);
}
