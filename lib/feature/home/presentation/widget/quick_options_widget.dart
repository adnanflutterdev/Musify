import 'package:flutter/material.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/theme/app_colors.dart';
import 'package:musify/core/widgets/custom_ink_well.dart';
import 'package:musify/feature/home/data/model/quick_action_data.dart';

class QuickOptionsWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    List<QuickActionData> quickOptions = [
      QuickActionData(
        icon: Icons.history,
        title: 'Recently Played',
        subTitle: 'Continue listening',
      ),
      QuickActionData(
        icon: Icons.favorite_border_rounded,
        title: 'Liked Songs',
        subTitle: 'Your favourites',
      ),
      QuickActionData(
        icon: Icons.star_rounded,
        title: 'Your Mix',
        subTitle: 'Personalized for you',
      ),
      QuickActionData(
        icon: Icons.bar_chart_rounded,
        title: 'Top Hits',
        subTitle: 'Trending tracks',
      ),
    ];
    return GridView.builder(
      shrinkWrap: true,
      padding: .zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.xs,
        mainAxisExtent: 46 + (2 * AppSpacing.sm),
      ),
      itemCount: quickOptions.length,
      itemBuilder: (context, index) {
        final data = quickOptions[index];
        return CustomInkWell(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              color: context.colors.primaryLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    color: context.colors.primary.withValues(alpha: 0.2),
                  ),
                  child: Center(
                    child: Icon(
                      data.icon,
                      color: AppThemeColors.primaryLight[index],
                    ),
                  ),
                ),
                AppSpacing.w8,
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              data.title,
                              maxLines: 1,
                              overflow: .ellipsis,
                              style: context.text.bodyMedium?.copyWith(
                                color: context.colors.textPrimary,
                              ),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 12),
                        ],
                      ),
                      Text(
                        data.subTitle,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
