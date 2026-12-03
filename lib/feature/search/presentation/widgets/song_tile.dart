import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/extension/list_extention.dart';
import 'package:musify/core/extension/string_extention.dart';
import 'package:musify/core/utils/app_navigator.dart';
import 'package:musify/feature/song/data/models/song.dart';
import 'package:musify/feature/song/providers/song_stream_provider.dart';
import 'package:musify/feature/song/screens/song_details_screen.dart';
import 'package:musify/feature/song/providers/song_selection_provider.dart';
import 'package:musify/core/utils/duration_label.dart';
import 'package:musify/core/utils/images.dart';

class SongTile extends ConsumerWidget {
  const SongTile({super.key, required this.song});
  final Song song;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSongSelectionOn = ref.watch(isSongSelectionOnProvider);
    final selectedSongNotifier = ref.watch(songSelectionProvider.notifier);
    final isSongSelected = ref.watch(isSongSelectedProvider(song.id));
    final songStream = ref.watch(songStreamProvider);
    final currentSongId = songStream.asData?.value.mediaItem?.id;

    final isSameSong = song.id == currentSongId;

    String subtitle = song.getArtists;
    if (subtitle.isEmpty) {
      subtitle =
          song.context.movie?.name ??
          song.classification.genres
              .map((g) => g.capitalize)
              .toList()
              .stringify;
    }

    return Material(
      color: (isSongSelectionOn && isSongSelected)
          ? context.colors.selection
          : isSameSong
          ? context.colors.primary
          : Colors.transparent,
      child: ListTile(
        onLongPress: () {
          if (isSongSelectionOn) {
            selectedSongNotifier.toggleSongSelection(song);
          } else {
            ref.read(isSongSelectionOnProvider.notifier).toggle();
            selectedSongNotifier.toggleSongSelection(song);
          }
        },
        onTap: () {
          if (isSongSelectionOn) {
            selectedSongNotifier.toggleSongSelection(song);
          } else {
            AppNavigator.push(SongDetailsScreen(song: song));
          }
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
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
          imageBuilder: (context, imageProvider) =>
              CircleAvatar(radius: 25, backgroundImage: imageProvider),
        ),
        title: Text(song.title, maxLines: 1, overflow: .ellipsis),
        subtitle: Row(
          children: [
            Expanded(child: Text(subtitle)),
            if (!isSongSelectionOn)
              Text(
                durationLabel(song.media.duration),
                style: context.text.labelMedium,
              ),
          ],
        ),
        trailing: (isSongSelectionOn && isSongSelected)
            ? Container(
                decoration: BoxDecoration(
                  shape: .circle,
                  color: context.colors.primaryDark,
                ),
                padding: const EdgeInsets.all(AppSpacing.xs),
                child: const Icon(Icons.check),
              )
            : null,
      ),
    );
  }
}
