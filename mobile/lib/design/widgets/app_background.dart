import 'package:material_ui/material_ui.dart';

import '../tokens.dart';

enum AppBackgroundVariant { full, subtle }

/// Nền pastel gradient tĩnh phía sau các bề mặt kính.
class AppBackground extends StatelessWidget {
  const AppBackground({
    super.key,
    this.variant = AppBackgroundVariant.full,
    required this.child,
  });

  final AppBackgroundVariant variant;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final blobsOpacity = variant == AppBackgroundVariant.subtle ? 0.55 : 1.0;

    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.bgSubtle),
        IgnorePointer(
          child: Opacity(
            opacity: blobsOpacity,
            child: Stack(
              fit: StackFit.expand,
              children: const [
                Positioned(
                  top: -120,
                  left: -80,
                  child: _Blob(
                    size: 320,
                    color: AppColors.bgGradientPink,
                  ),
                ),
                Positioned(
                  top: -60,
                  right: -100,
                  child: _Blob(
                    size: 360,
                    color: AppColors.bgGradientViolet,
                  ),
                ),
                Positioned(
                  bottom: -140,
                  left: 40,
                  child: _Blob(
                    size: 420,
                    color: AppColors.bgGradientBlue,
                  ),
                ),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withAlpha(0)],
        ),
      ),
    );
  }
}
