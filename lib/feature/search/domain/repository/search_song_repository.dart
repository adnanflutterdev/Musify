import 'package:musify/core/typedefs/typedefs.dart';
import 'package:musify/feature/search/data/model/search_item.dart';

abstract interface class SearchSongRepository {
  FResult<List<SongMatchResult>> searchSong({
    required String query,
    required SearchMode mode,
  });
}
