import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../state/notices_ui_state.dart';

class EmptyNoticeView extends StatelessWidget {
  final NoticeFilter filter;

  const EmptyNoticeView({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isUnreadFilter = filter == NoticeFilter.unread;

    final icon = isUnreadFilter
        ? Icons.task_alt_rounded
        : Icons.notifications_off_outlined;

    final titleKey = isUnreadFilter ? 'empty_unread_title' : 'empty_all_title';
    final subtitleKey = isUnreadFilter
        ? 'empty_unread_subtitle'
        : 'empty_all_subtitle';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 56, color: AppColors.primary),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(
              titleKey.tr(),
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark ? AppColors.lightText : AppColors.darkText,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              subtitleKey.tr(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppColors.mutedTextDark
                    : AppColors.mutedTextLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
