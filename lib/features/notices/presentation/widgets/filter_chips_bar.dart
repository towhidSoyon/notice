import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../state/notices_ui_state.dart';

class FilterChipsBar extends StatelessWidget {
  final NoticeFilter? selectedMainFilter;
  final NoticeFilter? selectedCategoryFilter;
  final NoticeFilter? selectedFilter;
  final ValueChanged<NoticeFilter> onFilterSelected;

  const FilterChipsBar({
    super.key,
    this.selectedMainFilter,
    this.selectedCategoryFilter,
    this.selectedFilter,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: NoticeFilter.values.map((filter) {
          bool isSelected = false;
          if (selectedMainFilter != null && selectedCategoryFilter != null) {
            if (filter == NoticeFilter.all) {
              isSelected =
                  selectedMainFilter == NoticeFilter.all &&
                  selectedCategoryFilter == null;
            } else if (filter == NoticeFilter.unread) {
              isSelected = selectedMainFilter == NoticeFilter.unread;
            } else {
              isSelected = selectedCategoryFilter == filter;
            }
          } else if (selectedFilter != null) {
            isSelected = filter == selectedFilter;
          } else {
            isSelected = filter == NoticeFilter.all;
          }

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: FilterChip(
              selected: isSelected,
              showCheckmark: false,
              label: Text(
                filter.labelKey.tr(),
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : (isDark ? AppColors.lightText : AppColors.darkText),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
              selectedColor: AppColors.primary,
              backgroundColor: isDark
                  ? AppColors.darkSurface
                  : AppColors.lightCyan,
              side: BorderSide(
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              onSelected: (_) => onFilterSelected(filter),
            ),
          );
        }).toList(),
      ),
    );
  }
}
