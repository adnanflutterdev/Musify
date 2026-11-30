import 'package:musify/feature/song/data/models/song.dart';

class SongSelection {
  final List<String> songIds;
  final List<Song> songs;

  SongSelection({required this.songIds, required this.songs});
}
