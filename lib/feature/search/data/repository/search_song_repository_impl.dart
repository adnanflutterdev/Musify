import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:musify/core/result/result.dart';
import 'package:musify/core/typedefs/typedefs.dart';
import 'package:musify/feature/search/data/data_source/search_song_data_source.dart';
import 'package:musify/feature/search/data/model/search_item.dart';
import 'package:musify/feature/search/domain/repository/search_song_repository.dart';

class SearchSongRepositoryImpl implements SearchSongRepository {
  final SearchSongDataSource dataSource;
  SearchSongRepositoryImpl(this.dataSource);

  @override
  FResult<List<SongMatchResult>> searchSong({
    required String query,
    required SearchMode mode,
  }) async {
    try {
      return Result.success(
        data: await dataSource.searchSong(query: query, mode: mode),
      );
    } on FirebaseException catch (e) {
      return Result.failure(e.message ?? 'Failed to find song');
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
        print(s);
      }
      return Result.failure('Failed to find song');
    }
  }
}
