import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/utils/images.dart';
import 'package:musify/core/widgets/custom_app_bar.dart';
import 'package:musify/core/widgets/custom_scaffold.dart';
// import 'package:musify/feature/search/presentation/widgets/song_tile.dart';
import 'package:musify/feature/song/providers/song_selection_provider.dart';

class SelectedSongsScreen extends ConsumerWidget {
  const SelectedSongsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final isSongSelectionOn = ref.watch(isSongSelectionOnProvider);
    final selectedSong = ref.watch(songSelectionProvider);
    return CustomScaffold(
      appBar: CustomAppBar(
        title: Text(
          'Selected Songs',
          textScaler: .noScaling,
          style: context.text.displaySmall,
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
                return ListTile(
                  key: Key(song.id),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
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
                  title: Text(song.title),
                  subtitle: Text(song.getArtists),
                  trailing: const Icon(Icons.drag_handle),
                );
              },
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.queue_music_rounded),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.play_circle_fill),
              ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.clear)),
            ],
          ),
        ],
      ),
    );
  }
}
