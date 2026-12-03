import 'package:audio_service/audio_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_shadow.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/extension/size_extention.dart';
import 'package:musify/core/utils/app_navigator.dart';
import 'package:musify/core/widgets/custom_ink_well.dart';
import 'package:musify/feature/account/presentation/provider/appearance_provider.dart';
import 'package:musify/feature/listening/presentation/providers/audio_player_provider.dart';
import 'package:musify/feature/song/data/models/song_selection.dart';
import 'package:musify/feature/song/providers/song_selection_provider.dart';
import 'package:musify/core/widgets/buttons/custom_button.dart';
import 'package:musify/feature/song/screens/selected_songs_screen.dart';

class SongSelectionBar extends ConsumerStatefulWidget {
  const SongSelectionBar({super.key, this.forPlaylist = false});
  final bool forPlaylist;

  @override
  ConsumerState<SongSelectionBar> createState() => _SongSelectionBarState();
}

class _SongSelectionBarState extends ConsumerState<SongSelectionBar> {
  bool _isExpanded = true;

  Future<void> playSelectedSongs({
    required SongSelection selectedSong,
    required SongSelectionNotifer songSelectionNotifier,
    required IsSongSelectionOnNotifier isSongSelectionOnNotifer,
  }) async {
    final audioPlayer = ref.read(audioPlayerProvider);
    List<MediaItem> mediaItems = selectedSong.songs
        .map((song) => song.toMediaItem())
        .toList();
    audioPlayer.playPlaylist(mediaItems, 0);
    songSelectionNotifier.clear();
    isSongSelectionOnNotifer.toggle();
  }

  @override
  Widget build(BuildContext context) {
    final selectedSong = ref.watch(songSelectionProvider);
    final isSongSelectionOn = ref.watch(isSongSelectionOnProvider);
    final songSelectionNotifier = ref.read(songSelectionProvider.notifier);
    final isSongSelectionOnNotifer = ref.watch(
      isSongSelectionOnProvider.notifier,
    );

    if (!isSongSelectionOn) {
      return const SizedBox.shrink();
    }

    final appearance = ref.watch(appearanceProvider);

    final themeMode = appearance.themeMode;
    final platformBrightness = MediaQuery.platformBrightnessOf(context);

    final isDarkMode = switch (themeMode) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => platformBrightness == Brightness.dark,
    };

    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.sm,
        right: AppSpacing.sm,
        bottom: AppSpacing.sm,
        top: AppSpacing.xs,
      ),
      child: CustomInkWell(
        onTap: () {
          _isExpanded = !_isExpanded;
          setState(() {});
        },
        borderRadius: AppSpacing.radiusXXl,
        child: Container(
          decoration: BoxDecoration(
            color: context.colors.surface.withValues(
              alpha: isDarkMode ? 0.5 : 1,
            ),
            borderRadius: BorderRadius.circular(AppSpacing.radiusXXl),
            border: Border.all(color: context.colors.surface),
            boxShadow: [AppShadow.shadowLvl1(context)],
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: _isExpanded ? AppSpacing.md : AppSpacing.sm,
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              _buildPrimaryContentRow(
                selectedSong: selectedSong,
                songSelectionNotifier: songSelectionNotifier,
                isSongSelectionOnNotifer: isSongSelectionOnNotifer,
              ),
              if (_isExpanded) ...[
                AppSpacing.h8,
                _buildExpandedState(
                  selectedSong: selectedSong,
                  songSelectionNotifier: songSelectionNotifier,
                ),
                AppSpacing.h8,
                SizedBox(
                  width: context.width,
                  child: CustomIconButton(
                    onPressed: () => playSelectedSongs(
                      selectedSong: selectedSong,
                      songSelectionNotifier: songSelectionNotifier,
                      isSongSelectionOnNotifer: isSongSelectionOnNotifer,
                    ),
                    icon: Icons.play_arrow_rounded,
                    style: context.text.titleMedium?.copyWith(
                      color: context.colors.white,
                    ),
                    borderColor: context.colors.primaryLight,
                    backgroundColor: context.colors.primaryDark,
                    title: 'Play ${selectedSong.songIds.length} Selected',
                    iconSize: 30,
                    foregroundColor: context.colors.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryContentRow({
    required SongSelection selectedSong,
    required SongSelectionNotifer songSelectionNotifier,
    required IsSongSelectionOnNotifier isSongSelectionOnNotifer,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: .circle,
            color: context.colors.primaryDark,
          ),
          child: Center(
            child: Text(
              selectedSong.songIds.length.toString(),
              style: context.text.headlineMedium?.copyWith(
                color: context.colors.white,
              ),
            ),
          ),
        ),

        AppSpacing.w8,
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text('Songs Selected', style: context.text.titleMedium),

              if (!_isExpanded) ...[
                AppSpacing.h4,
                Builder(
                  builder: (_) {
                    int songsCount = selectedSong.songIds.length;
                    int extaSongsCount = 0;
                    if (songsCount > 3) {
                      extaSongsCount = songsCount - 3;
                    }
                    return Row(
                      spacing: AppSpacing.xs,
                      children: [
                        ...List.generate(songsCount.clamp(0, 3), (index) {
                          return CachedNetworkImage(
                            imageUrl:
                                selectedSong.songs[index].media.coverImage,
                            imageBuilder: (context, imageProvider) {
                              return Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: .circle,
                                  image: DecorationImage(image: imageProvider),
                                ),
                              );
                            },
                          );
                        }),

                        if (extaSongsCount > 0)
                          Container(
                            height: 35,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusRound,
                              ),
                              color: context.colors.background,
                              border: Border.all(
                                width: 0.5,
                                color: context.colors.textPrimary,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            child: Center(child: Text('+$extaSongsCount')),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ],
          ),
        ),
        if (_isExpanded)
          CustomIconButton(
            onPressed: () {
              songSelectionNotifier.clear();
              isSongSelectionOnNotifer.toggle();
            },
            title: 'Clear',
            foregroundColor: context.colors.primaryDark,
            backgroundColor: context.colors.background.withValues(alpha: 0.5),
            icon: Icons.delete_outline_rounded,
          )
        else if (selectedSong.songIds.isNotEmpty)
          CustomIconButton(
            onPressed: () => playSelectedSongs(
              selectedSong: selectedSong,
              songSelectionNotifier: songSelectionNotifier,
              isSongSelectionOnNotifer: isSongSelectionOnNotifer,
            ),
            title: 'Play ${selectedSong.songIds.length == 1 ? '' : 'All'}',
            foregroundColor: context.colors.primary,
            icon: Icons.play_arrow_rounded,
          ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: Icon(
            _isExpanded
                ? Icons.keyboard_arrow_up_rounded
                : Icons.keyboard_arrow_down_rounded,
            size: 30,
          ),
        ),
      ],
    );
  }

  Widget _buildExpandedState({
    required SongSelection selectedSong,
    required SongSelectionNotifer songSelectionNotifier,
  }) {
    int maxChipAllowed = 5;
    int extaSongsCount = 0;
    double chipWidth = (context.width * 0.5) - (2 * AppSpacing.md);
    int songsCount = selectedSong.songIds.length;
    if (songsCount > maxChipAllowed) {
      extaSongsCount = songsCount - maxChipAllowed;
    }
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.sm,
      alignment: .start,
      runAlignment: .start,
      children: [
        ...List.generate(songsCount.clamp(0, maxChipAllowed), (index) {
          final song = selectedSong.songs[index];
          return Container(
            width: chipWidth,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusRound),
              color: context.colors.surfaceVariant,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              children: [
                CachedNetworkImage(
                  imageUrl: song.media.coverImage,
                  imageBuilder: (context, imageProvider) {
                    return Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        shape: .circle,
                        image: DecorationImage(image: imageProvider),
                      ),
                    );
                  },
                ),
                AppSpacing.w4,
                Expanded(
                  child: Text(
                    '${song.title} - ${song.getArtists}',
                    maxLines: 1,
                    overflow: .ellipsis,
                  ),
                ),
                CustomInkWell(
                  child: const Padding(
                    padding: EdgeInsets.all(AppSpacing.xs),
                    child: Icon(Icons.close, size: 18),
                  ),
                  onTap: () {
                    songSelectionNotifier.toggleSongSelection(song);
                  },
                ),
              ],
            ),
          );
        }),

        CustomInkWell(
          onTap: () {
            AppNavigator.push(const SelectedSongsScreen());
          },
          borderRadius: AppSpacing.radiusRound,
          child: Container(
            width: ((songsCount % 2 == 0) && extaSongsCount == 0)
                ? null
                : chipWidth,
            height: 30 + (2 * AppSpacing.xs),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusRound),
              color: context.colors.background,
              border: Border.all(width: 0.5, color: context.colors.textPrimary),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  if (extaSongsCount > 0)
                    Text('+$extaSongsCount more')
                  else
                    const Text('View All'),
                  AppSpacing.w4,
                  const Icon(Icons.arrow_outward_rounded, size: 20),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
