import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/extension/app_theme_extention.dart';
import 'package:musify/core/utils/app_navigator.dart';
import 'package:musify/feature/home/presentation/widget/song_list.dart';
import 'package:musify/feature/playlist/presentation/screens/create_playlist_screen.dart';

class PlaylistTab extends ConsumerWidget {
  const PlaylistTab({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void push() {
      AppNavigator.push(const CreatePlaylistScreen());
    }

    final playlists = [];

    return Column(
      children: [
        if (playlists.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: playlists.length,
              itemBuilder: (context, index) {
                final playlist = playlists[index];
                return SongList(
                  title: playlist['title'],
                  songsIds: playlist['songs'],
                );
              },
            ),
          ),
        if (playlists.isEmpty)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('No playlists', style: context.text.bodySmall),
                TextButton(
                  onPressed: push,
                  style: TextButton.styleFrom(
                    backgroundColor: context.colors.surfaceVariant,
                  ),
                  child: Text('Create playlist', style: context.text.bodySmall),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
