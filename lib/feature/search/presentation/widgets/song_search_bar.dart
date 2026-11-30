import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/extension/string_extention.dart';
import 'package:musify/core/widgets/custom_app_bar.dart';
import 'package:musify/core/widgets/custom_text_form_field.dart';
import 'package:musify/feature/search/data/model/search_item.dart';
import 'package:musify/feature/search/presentation/providers/search_mode_provider.dart';

class SongSearchBar extends ConsumerStatefulWidget {
  const SongSearchBar({
    super.key,
    required this.isTyping,
    required this.searchController,
  });
  final ValueNotifier<bool> isTyping;
  final TextEditingController searchController;
  @override
  ConsumerState<SongSearchBar> createState() => _SongSearchBarState();
}

class _SongSearchBarState extends ConsumerState<SongSearchBar> {
  Timer? _searchTimeout;

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(searchModeProvider);
    return CustomAppBar(
      hasLeading: false,
      verticalPadding: AppSpacing.h4,
      buildAppLogo: true,
      title: Text(
        'Search',
        textScaler: .noScaling,
        style: context.text.displayLarge?.copyWith(
          color: context.colors.primary,
          letterSpacing: 1.1,
          fontFamily: 'Serif',
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.md,
          left: AppSpacing.md,
          right: AppSpacing.md,
        ),
        child: ValueListenableBuilder(
          valueListenable: widget.searchController,
          builder: (context, query, _) {
            return Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    prefixIconSize: 25,
                    controller: widget.searchController,
                    prefixIcon: Icons.search_rounded,
                    suffixIcon: query.text.isNotEmpty ? Icons.close : null,
                    hintText: 'Search song by "${mode.name.toUpperCase()}"',
                    onSuffixIconTapped: () async {
                      widget.searchController.clear();
                    },
                    onChanged: (value) {
                      widget.isTyping.value = true;

                      // Resetting timer
                      _searchTimeout?.cancel();
                      _searchTimeout = Timer(
                        const Duration(milliseconds: 500),
                        () {
                          widget.isTyping.value = false;
                        },
                      );
                    },
                  ),
                ),
                AppSpacing.w8,
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: context.colors.primary),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  padding: const EdgeInsets.only(
                    left: AppSpacing.md,
                    right: AppSpacing.sm,
                  ),
                  child: PopupMenuButton(
                    padding: EdgeInsetsGeometry.zero,

                    icon: Row(
                      children: [
                        Text(
                          mode.name.capitalize,
                          style: context.text.bodyLarge,
                        ),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                    itemBuilder: (context) {
                      return SearchMode.values
                          .map(
                            (mode) => PopupMenuItem(
                              value: mode,
                              child: Text(mode.name.capitalize),
                              onTap: () {
                                ref
                                    .read(searchModeProvider.notifier)
                                    .changeSearchMode(mode);
                              },
                            ),
                          )
                          .toList();
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
