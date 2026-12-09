import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'classes':
        return Icons.menu_book_rounded;
      case 'exams':
        return Icons.quiz_rounded;
      case 'general':
      default:
        return Icons.campaign_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isBangla = context.locale.languageCode == 'bn';

    final title = isBangla ? notice.titleBn : notice.titleEn;
    final body = isBangla ? notice.bodyBn : notice.bodyEn;

    String formattedDate;
    try {
      formattedDate = DateFormat.yMMMd(
        context.locale.languageCode,
      ).format(notice.publishedAt);
    } catch (_) {
      formattedDate = DateFormat.yMMMd().format(notice.publishedAt);
    }

    final isUnread = !notice.isRead;

    final backgroundColor = isUnread
        ? (isDark ? AppColors.darkCyanSurface : AppColors.lightCyan)
        : (isDark ? AppColors.darkSurface : AppColors.lightSurface);

    final borderColor = isUnread
        ? AppColors.primary
        : (isDark ? AppColors.darkBorder : AppColors.lightBorder);

    return Semantics(
      button: true,
      selected: isExpanded,
      label:
          '${notice.category} notice: $title, ${isUnread ? "unread" : "read"}',
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: borderColor, width: isUnread ? 1.5 : 1.0),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isUnread) Container(width: 4, color: AppColors.primary),
                Expanded(
                  child: InkWell(
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _getCategoryIcon(notice.category),
                                size: 18,
                                color: isUnread
                                    ? AppColors.primary
                                    : (isDark
                                          ? AppColors.mutedTextDark
                                          : AppColors.mutedTextLight),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                notice.category.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                  color: isUnread
                                      ? AppColors.primary
                                      : (isDark
                                            ? AppColors.mutedTextDark
                                            : AppColors.mutedTextLight),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              if (isUnread)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    'unread_badge'.tr(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              Text(
                                formattedDate,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark
                                      ? AppColors.mutedTextDark
                                      : AppColors.mutedTextLight,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: isUnread
                                        ? FontWeight.bold
                                        : FontWeight.w500,
                                    color: isDark
                                        ? AppColors.lightText
                                        : AppColors.darkText,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                color: isDark
                                    ? AppColors.mutedTextDark
                                    : AppColors.mutedTextLight,
                              ),
                            ],
                          ),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOutCubic,
                            child: isExpanded
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: AppSpacing.md),
                                      const Divider(height: 1),
                                      const SizedBox(height: AppSpacing.md),
                                      Text(
                                        body,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              height: 1.5,
                                              color: isDark
                                                  ? AppColors.lightText
                                                        .withValues(alpha: 0.9)
                                                  : AppColors.darkText
                                                        .withValues(alpha: 0.9),
                                            ),
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
