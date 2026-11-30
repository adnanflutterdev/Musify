import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/utils/app_navigator.dart';
import 'package:musify/core/widgets/custom_ink_well.dart';
import 'package:musify/feature/song/providers/song_selection_provider.dart';

import 'package:musify/core/widgets/buttons/custom_button.dart';
import 'package:musify/feature/song/screens/selected_songs_screen.dart';

class SongSelectionBar extends ConsumerWidget {
  const SongSelectionBar({super.key, this.forPlaylist = false});
  final bool forPlaylist;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSongSelectionOn = ref.watch(isSongSelectionOnProvider);
    final selectedSong = ref.watch(songSelectionProvider);

    if (isSongSelectionOn) {
      return CustomInkWell(
        onTap: () {
          AppNavigator.push(const SelectedSongsScreen());
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(color: context.colors.surface),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text('Song Selection is ON', style: context.text.bodyLarge),
                  Text('Songs Selected (${selectedSong.songIds.length})'),
                ],
              ),
              const Spacer(),
              if (!forPlaylist)
                IconButton(
                  onPressed: () {
                    ref.read(isSongSelectionOnProvider.notifier).toggle();
                    ref.read(songSelectionProvider.notifier).clear();
                  },
                  icon: Icon(Icons.clear, color: context.colors.error),
                ),
              if (forPlaylist)
                CustomTextButton(
                  onPressed: () {
                    AppNavigator.pop();
                  },
                  title: 'Add',
                ),
            ],
          ),
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
