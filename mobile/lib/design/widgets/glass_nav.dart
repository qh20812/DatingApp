import 'package:material_ui/material_ui.dart';

import '../tokens.dart';
import 'glass_container.dart';

class GlassNavBar extends StatelessWidget {
  const GlassNavBar({
    super.key,
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: GlassContainer(
        variant: GlassVariant.thin,
        borderRadius: BorderRadius.circular(AppRadius.full),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}

class GlassTabItem {
  const GlassTabItem({required this.label, this.icon});

  final String label;
  final Widget? icon;
}

class GlassTabBar extends StatelessWidget {
  const GlassTabBar({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onSelected,
  });

  final List<GlassTabItem> items;
  final int activeIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return GlassContainer(
      variant: GlassVariant.thin,
      borderRadius: BorderRadius.circular(AppRadius.full),
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var index = 0; index < items.length; index++)
            Padding(
              padding: EdgeInsets.only(
                right: index == items.length - 1 ? 0 : AppSpacing.xs,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  onTap: () => onSelected(index),
                  child: AnimatedContainer(
                    duration: reduceMotion ? Duration.zero : AppMotion.fast,
                    curve: AppMotion.standard,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: index == activeIndex
                          ? AppGlass.regularFill
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (items[index].icon != null) ...[
                          items[index].icon!,
                          const SizedBox(width: AppSpacing.xs),
                        ],
                        Text(
                          items[index].label,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: index == activeIndex
                                ? AppColors.text
                                : AppColors.textMuted,
                            fontWeight: AppTypography.medium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
