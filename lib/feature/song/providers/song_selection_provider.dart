import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/feature/song/data/models/song.dart';
import 'package:musify/feature/song/data/models/song_selection.dart';

class IsSongSelectionOnNotifier extends Notifier<bool> {
  @override
  bool build() {
    return false;
  }

  void toggle() {
    state = !state;
  }
}

class SongSelectionNotifer extends Notifier<SongSelection> {
  @override
  SongSelection build() {
    return SongSelection(songIds: [], songs: []);
  }

  void toggleSongSelection(Song song) {
    List<String> songIds = state.songIds;
    List<Song> songs = state.songs;
    bool isSelected = songIds.contains(song.id);

    if (isSelected) {
      int songIndex = songIds.indexOf(song.id);

      songIds.removeAt(songIndex);
      songs.removeAt(songIndex);
    } else {
      songIds.add(song.id);
      songs.add(song);
    }
    state = SongSelection(songIds: songIds, songs: songs);
  }

  void reorderSong({
    required int oldIndex,
    required int newIndex,
    required Song song,
  }) {
    List<String> songIds = state.songIds;
    List<Song> songs = state.songs;
    songIds.removeAt(oldIndex);
    songs.removeAt(oldIndex);

    songIds.insert(newIndex, song.id);
    songs.insert(newIndex, song);

    state = SongSelection(songIds: songIds, songs: songs);
  }

  void clear() {
    state = SongSelection(songIds: [], songs: []);
  }
}

final isSongSelectionOnProvider =
    NotifierProvider<IsSongSelectionOnNotifier, bool>(
      () => IsSongSelectionOnNotifier(),
    );

final songSelectionProvider =
    NotifierProvider<SongSelectionNotifer, SongSelection>(
      () => SongSelectionNotifer(),
    );

final isSongSelectedProvider = Provider.family<bool, String>((ref, songId) {
  final selectedSong = ref.watch(songSelectionProvider);
  return selectedSong.songIds.contains(songId);
});
