import 'package:flutter/widgets.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/extension/size_extention.dart';
import 'package:musify/core/theme/app_colors.dart';

class GreetingWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final hr = DateTime.now().hour;
    String partOfDay = '';
    switch (hr) {
      case > 5:
        partOfDay = 'Morning';
      case > 11:
        partOfDay = 'Afternoon';
      case > 16 && < 19:
        partOfDay = 'Evening';
      default:
        partOfDay = 'Night';
    }

    return SizedBox(
      width: context.width,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text('Good $partOfDay 👋', style: context.text.bodyLarge),
          Text(
            'What do you want to hear?',
            style: context.text.displaySmall,
            textScaler: .noScaling,
          ),
          AppSpacing.h2,
          Container(
            height: 6,
            width: context.width / 5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              gradient: const LinearGradient(colors: AppThemeColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
