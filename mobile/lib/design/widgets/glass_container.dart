import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../tokens.dart';

enum GlassVariant { thin, regular, thick }

/// Bề mặt kính mờ kiểu iOS dùng chung cho mobile.
///
/// Tự fallback sang surface đặc khi [solid] = true hoặc khi hệ thống bật
/// high contrast / giảm trong suốt.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    this.variant = GlassVariant.regular,
    this.borderRadius,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.solid = false,
    this.child,
  });

  final GlassVariant variant;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final bool solid;
  final Widget? child;

  double get _blur => switch (variant) {
    GlassVariant.thin => AppGlass.thinBlur,
    GlassVariant.regular => AppGlass.regularBlur,
    GlassVariant.thick => AppGlass.thickBlur,
  };

  Color get _fill => switch (variant) {
    GlassVariant.thin => AppGlass.thinFill,
    GlassVariant.regular => AppGlass.regularFill,
    GlassVariant.thick => AppGlass.thickFill,
  };

  Color get _border => switch (variant) {
    GlassVariant.thin => AppGlass.thinBorder,
    GlassVariant.regular => AppGlass.regularBorder,
    GlassVariant.thick => AppGlass.thickBorder,
  };

  Color get _highlight => switch (variant) {
    GlassVariant.thin => AppGlass.thinHighlight,
    GlassVariant.regular => AppGlass.regularHighlight,
    GlassVariant.thick => AppGlass.thickHighlight,
  };

  List<BoxShadow> get _shadow => switch (variant) {
    GlassVariant.thin => AppGlass.thinShadow,
    GlassVariant.regular => AppGlass.regularShadow,
    GlassVariant.thick => AppGlass.thickShadow,
  };

  BorderRadius get _defaultRadius => BorderRadius.circular(
    switch (variant) {
      GlassVariant.thin => AppRadius.xl,
      GlassVariant.regular => AppRadius.xxl,
      GlassVariant.thick => AppRadius.xxxl,
    },
  );

  @override
  Widget build(BuildContext context) {
    final reducedTransparency =
        MediaQuery.maybeOf(context)?.highContrast ?? false;
    final useSolid = solid || reducedTransparency;
    final radius = borderRadius ?? _defaultRadius;

    final content = DecoratedBox(
      decoration: BoxDecoration(
        color: useSolid
            ? AppColors.surface
            : Color.alphaBlend(_highlight.withAlpha(48), _fill),
        borderRadius: radius,
        border: Border.all(
          color: useSolid ? AppColors.border : _border,
        ),
      ),
      child: Container(
        width: width,
        height: height,
        padding: padding,
        child: child,
      ),
    );

    final surface = useSolid
        ? content
        : ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: _blur, sigmaY: _blur),
              child: content,
            ),
          );

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: _shadow,
      ),
      child: surface,
    );
  }
}
