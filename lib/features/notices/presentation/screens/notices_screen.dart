import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/notices_controller.dart';
import '../widgets/debug_panel_sheet.dart';
import '../widgets/empty_notice_view.dart';
import '../widgets/error_notice_view.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/skeleton_notice_card.dart';
import '../widgets/unread_count_badge.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  static const String routeName = 'notices';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    ref.listen(noticesControllerProvider, (previous, next) {
      next.whenData((uiState) {
        if (uiState.snackbarMessage != null) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                uiState.snackbarMessage!.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              behavior: SnackBarBehavior.floating,
              backgroundColor: const Color(0xFF1E293B),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              margin: const EdgeInsets.all(AppSpacing.md),
              action: SnackBarAction(
                label: 'retry'.tr(),
                textColor: AppColors.primaryLight,
                onPressed: () {
                  if (uiState.retryNoticeId != null) {
                    ref
                        .read(noticesControllerProvider.notifier)
                        .retryMarkAsRead(uiState.retryNoticeId!);
                  } else if (uiState.isMarkingAllReadFailed) {
                    ref
                        .read(noticesControllerProvider.notifier)
                        .markAllAsRead();
                  }
                },
              ),
              duration: const Duration(seconds: 4),
            ),
          );
          ref.read(noticesControllerProvider.notifier).clearSnackbarMessage();
        }
      });
    });

    final noticesStateAsync = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    final unreadCount = noticesStateAsync.asData?.value.unreadCount ?? 0;
    final isMarkingAllRead =
        noticesStateAsync.asData?.value.isMarkingAllRead ?? false;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'app_title'.tr(),
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (kDebugMode)
            IconButton(
              icon: const Icon(Icons.bug_report_rounded),
              tooltip: 'debug_title'.tr(),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => const DebugPanelSheet(),
              ),
            ),
          Semantics(
            button: true,
            label: context.locale.languageCode == 'en'
                ? 'Switch to Bangla'
                : 'Switch to English',
            child: TextButton(
              onPressed: () {
                if (context.locale.languageCode == 'en') {
                  context.setLocale(const Locale('bn'));
                } else {
                  context.setLocale(const Locale('en'));
                }
              },
              child: Text(
                context.locale.languageCode == 'en' ? 'বাংলা' : 'EN',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: TextButton.icon(
                onPressed: isMarkingAllRead
                    ? null
                    : () => controller.markAllAsRead(),
                icon: isMarkingAllRead
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primary,
                        ),
                      )
                    : const Icon(Icons.done_all_rounded, size: 18),
                label: Text(
                  'mark_all_read'.tr(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.sm),
            noticesStateAsync.maybeWhen(
              data: (uiState) => FilterChipsBar(
                selectedMainFilter: uiState.mainFilter,
                selectedCategoryFilter: uiState.categoryFilter,
                selectedFilter: uiState.filter,
                onFilterSelected: (filter) => controller.setFilter(filter),
              ),
              orElse: () => const SizedBox.shrink(),
            ),
            const SizedBox(height: AppSpacing.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Row(
                children: [
                  UnreadCountBadge(unreadCount: unreadCount),
                  const Spacer(),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: noticesStateAsync.when(
                loading: () => ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  itemCount: 5,
                  itemBuilder: (context, index) => const SkeletonNoticeCard(),
                ),
                error: (error, stackTrace) =>
                    ErrorNoticeView(onRetry: () => controller.refreshNotices()),
                data: (uiState) {
                  final filteredNotices = uiState.filteredNotices;

                  if (filteredNotices.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: () => controller.refreshNotices(),
                      color: AppColors.primary,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.15,
                          ),
                          EmptyNoticeView(filter: uiState.filter),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => controller.refreshNotices(),
                    color: AppColors.primary,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      itemCount: filteredNotices.length,
                      itemBuilder: (context, index) {
                        final notice = filteredNotices[index];
                        final isExpanded =
                            notice.id == uiState.expandedNoticeId;

                        return NoticeCard(
                          notice: notice,
                          isExpanded: isExpanded,
                          onTap: () => controller.toggleExpand(notice.id),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
