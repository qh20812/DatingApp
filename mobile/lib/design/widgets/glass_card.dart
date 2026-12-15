import 'package:material_ui/material_ui.dart';

import '../tokens.dart';
import 'glass_container.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    this.variant = GlassVariant.regular,
    this.padding,
    required this.child,
  });

  final GlassVariant variant;
  final EdgeInsetsGeometry? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      variant: variant,
      padding: padding ?? const EdgeInsets.all(AppSpacing.xl),
      child: child,
    );
  }
}
