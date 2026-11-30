import 'package:musify/core/typedefs/typedefs.dart';
import 'package:musify/core/usecase/usecase.dart';
import 'package:musify/feature/search/data/model/search_item.dart';
import 'package:musify/feature/search/domain/repository/search_song_repository.dart';

class SearchSongUsecase
    extends FUsecase<List<SongMatchResult>, SearchQueryParams> {
  final SearchSongRepository repository;
  SearchSongUsecase(this.repository);
  @override
  FResult<List<SongMatchResult>> call(SearchQueryParams param) async {
    return repository.searchSong(query: param.query, mode: param.mode);
  }
}

typedef SearchQueryParams = ({String query, SearchMode mode});
