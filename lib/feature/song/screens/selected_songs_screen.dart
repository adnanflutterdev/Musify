import 'package:audio_service/audio_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/extension/list_extention.dart';
import 'package:musify/core/extension/string_extention.dart';
import 'package:musify/core/utils/app_navigator.dart';
import 'package:musify/core/utils/images.dart';
import 'package:musify/core/widgets/buttons/custom_button.dart';
import 'package:musify/core/widgets/custom_app_bar.dart';
import 'package:musify/core/widgets/custom_scaffold.dart';
import 'package:musify/feature/listening/presentation/providers/audio_player_provider.dart';
import 'package:musify/feature/song/providers/song_selection_provider.dart';

class SelectedSongsScreen extends ConsumerWidget {
  const SelectedSongsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSong = ref.watch(songSelectionProvider);
    final isSongSelectionOnNotifer = ref.read(
      isSongSelectionOnProvider.notifier,
    );
    final songSelectionNotifier = ref.read(songSelectionProvider.notifier);

    void clearAndPop() {
      songSelectionNotifier.clear();
      isSongSelectionOnNotifer.toggle();
      AppNavigator.pop();
    }

    return CustomScaffold(
      appBar: CustomAppBar(
        title: Text(
          'Selected Songs',
          textScaler: .noScaling,
          style: context.text.displaySmall,
        ),
        trailing: CustomIconButton(
          onPressed: clearAndPop,
          title: 'Clear',
          icon: Icons.delete_outline,
          foregroundColor: context.colors.primary,
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.md,
      ),
      body: Column(
        children: [
          Expanded(
            child: ReorderableListView.builder(
              itemCount: selectedSong.songIds.length,
              onReorderItem: (oldIndex, newIndex) {
                ref
                    .read(songSelectionProvider.notifier)
                    .reorderSong(
                      oldIndex: oldIndex,
                      newIndex: newIndex,
                      song: selectedSong.songs[oldIndex],
                    );
              },
              itemBuilder: (context, index) {
                final song = selectedSong.songs[index];
                String subtitle = song.getArtists;
                if (subtitle.isEmpty) {
                  subtitle =
                      song.context.movie?.name ??
                      song.classification.genres
                          .map((g) => g.capitalize)
                          .toList()
                          .stringify;
                }
                return ListTile(
                  key: Key(song.id),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  minTileHeight: 46,
                  horizontalTitleGap: 8,
                  leading: CachedNetworkImage(
                    imageUrl: song.media.coverImage,
                    placeholder: (context, url) => CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(AppImages.coverImage),
                    ),
                    errorWidget: (context, url, error) => CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(AppImages.coverImage),
                    ),
                    imageBuilder: (context, imageProvider) => CircleAvatar(
                      radius: 25,
                      backgroundImage: imageProvider,
                    ),
                  ),
                  title: Text(song.title, maxLines: 1, overflow: .ellipsis),
                  subtitle: Text(subtitle),
                  trailing: const Icon(Icons.drag_handle),
                );
              },
            ),
          ),

          Padding(
            padding: const .symmetric(vertical: AppSpacing.sm),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: context.colors.info),
                AppSpacing.w4,
                const Text('Hold & Drag songs to reorder them'),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: CustomIconButton(
                  onPressed: () async {
                    final audioPlayer = ref.read(audioPlayerProvider);
                    List<MediaItem> mediaItems = selectedSong.songs
                        .map((song) => song.toMediaItem())
                        .toList();
                    await audioPlayer.addPlayPlaylistToQueue(mediaItems);
                    clearAndPop();
                  },
                  iconSize: 30,
                  title: 'Add to Queue',
                  icon: Icons.playlist_add_rounded,
                ),
              ),
              AppSpacing.w8,
              Expanded(
                flex: 3,
                child: CustomIconButton(
                  onPressed: () {
                    final audioPlayer = ref.read(audioPlayerProvider);
                    List<MediaItem> mediaItems = selectedSong.songs
                        .map((song) => song.toMediaItem())
                        .toList();
                    audioPlayer.playPlaylist(mediaItems, 0);
                    clearAndPop();
                  },
                  title: 'Play',
                  iconSize: 30,
                  icon: Icons.play_arrow_rounded,
                  foregroundColor: context.colors.white,
                  borderColor: context.colors.primaryLight,
                  backgroundColor: context.colors.primaryDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
