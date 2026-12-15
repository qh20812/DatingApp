import 'package:material_ui/material_ui.dart';

import '../tokens.dart';
import 'glass_container.dart';

Future<T?> showGlassModal<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
  WidgetBuilder? footerBuilder,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: const Color(0x3818181B),
    builder: (dialogContext) {
      final theme = Theme.of(dialogContext);
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.all(AppSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: GlassContainer(
            variant: GlassVariant.thick,
            borderRadius: BorderRadius.circular(AppRadius.xxxl),
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _OverlayHeader(title: title, theme: theme),
                const SizedBox(height: AppSpacing.lg),
                Flexible(child: builder(dialogContext)),
                if (footerBuilder != null) ...[
                  const SizedBox(height: AppSpacing.xl),
                  footerBuilder(dialogContext),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<T?> showGlassSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
  WidgetBuilder? footerBuilder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    elevation: 0,
    isScrollControlled: true,
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      return SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
          ),
          child: GlassContainer(
            variant: GlassVariant.thick,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xxxl),
            ),
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _OverlayHeader(title: title, theme: theme),
                const SizedBox(height: AppSpacing.lg),
                Flexible(child: builder(sheetContext)),
                if (footerBuilder != null) ...[
                  const SizedBox(height: AppSpacing.xl),
                  footerBuilder(sheetContext),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _OverlayHeader extends StatelessWidget {
  const _OverlayHeader({required this.title, required this.theme});

  final String title;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: 'Đóng',
          icon: const Icon(Icons.close),
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}
