import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../data/datasources/mock_api_debug_controller.dart';
import '../../data/datasources/notice_datasource_providers.dart';
import '../providers/notices_controller.dart';

class DebugPanelSheet extends ConsumerWidget {
  const DebugPanelSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugController = ref.watch(mockApiDebugControllerProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.bug_report_rounded,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'debug_title'.tr(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              SwitchListTile(
                title: Text('debug_fail_load'.tr()),
                subtitle: const Text('Simulate 500 error on next GET /notices'),
                value: debugController.failNextLoadOnce,
                onChanged: (value) {
                  debugController.failNextLoadOnce = value;
                  ref.read(noticesControllerProvider.notifier).refreshNotices();
                },
              ),
              SwitchListTile(
                title: Text('debug_fail_save'.tr()),
                subtitle: const Text('Simulate 500 error on next POST read'),
                value: debugController.failNextSaveOnce,
                onChanged: (value) {
                  debugController.failNextSaveOnce = value;
                  ref.invalidate(mockApiDebugControllerProvider);
                },
              ),
              SwitchListTile(
                title: Text('debug_empty_list'.tr()),
                subtitle: const Text('Return empty notices list from server'),
                value: debugController.simulateEmptyResponse,
                onChanged: (value) {
                  debugController.simulateEmptyResponse = value;
                  ref.read(noticesControllerProvider.notifier).refreshNotices();
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'API Delay Mode',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              SegmentedButton<MockDelayMode>(
                segments: [
                  ButtonSegment(
                    value: MockDelayMode.normal,
                    label: Text('debug_delay_500ms'.tr()),
                  ),
                  ButtonSegment(
                    value: MockDelayMode.slow,
                    label: Text('debug_delay_5s'.tr()),
                  ),
                ],
                selected: {debugController.delayMode},
                onSelectionChanged: (Set<MockDelayMode> newSelection) {
                  debugController.delayMode = newSelection.first;
                  ref.invalidate(mockApiDebugControllerProvider);
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.all(AppSpacing.md),
                ),
                onPressed: () {
                  debugController.reset();
                  ref.read(noticesControllerProvider.notifier).refreshNotices();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('debug_reset'.tr())));
                },
                icon: const Icon(Icons.refresh_rounded),
                label: Text('debug_reset'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
