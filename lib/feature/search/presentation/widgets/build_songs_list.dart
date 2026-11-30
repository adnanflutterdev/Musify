import 'package:flutter/material.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/feature/search/presentation/widgets/song_tile.dart';
import 'package:musify/feature/song/data/models/song.dart';

class BuildSongsList extends StatelessWidget {
  const BuildSongsList({super.key, required this.songs, this.scrollController});
  final List<Song> songs;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        itemCount: songs.length,
        controller: scrollController,
        itemBuilder: (context, index) {
          Song song = songs[index];

          return SongTile(song: song);
        },
      ),
    );
  }
}
