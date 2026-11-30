import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/result/result.dart';
import 'package:musify/core/typedefs/typedefs.dart';
import 'package:musify/feature/search/domain/usecase/search_song_usecase.dart';
import 'package:musify/feature/search/presentation/providers/di.dart';
import 'package:musify/feature/song/data/models/song.dart';
import 'package:musify/feature/song/domain/usecase/get_songs_by_ids_usecase.dart';
import 'package:musify/feature/song/providers/di.dart';

class SearchSongNotifier extends AsyncNotifier<List<Song>> {
  late final SearchSongUsecase _searchSongUsecase;
  late final GetSongsByIdsUsecase _getSongsByIdsUsecase;
  final SearchQueryParams param;

  SearchSongNotifier(this.param);
  @override
  FutureOr<List<Song>> build() async {
    _searchSongUsecase = ref.read(searchSongUsecaseProvider);
    _getSongsByIdsUsecase = ref.read(getSongsByIdsUsecaseProvider);

    return await searchSongs();
  }

  Future<List<Song>> searchSongs() async {
    final result = await _searchSongUsecase(param);
    if (result.success) {
      final songIds =
          result.data?.map((result) => result.item.songId).toList() ?? [];
      final songsResult = await _getSongsByIdsUsecase(
        GetSongsByIdsUsecaseParams(songIds),
      );
      if (songsResult.success) {
        return songsResult.data ?? [];
      }
    }
    return [];
  }

  FResult<void> loadMoreSearchedSongs() async {
    final result = await _searchSongUsecase(param);
    if (result.success) {
      final songIds =
          result.data?.map((result) => result.item.songId).toList() ?? [];
      if (songIds.isEmpty) {
        state = state;
        return Result.failure('No more songs');
      }
      final songsResult = await _getSongsByIdsUsecase(
        GetSongsByIdsUsecaseParams(songIds),
      );
      if (songsResult.success) {
        state = AsyncData([...state.value ?? [], ...songsResult.data ?? []]);
        return songsResult;
      }
    }
    return result;
  }
  // FResult<void> loadMoreSearchedSongs(SearchQueryParams param) async {
  //   state = const AsyncLoading();
  //   final result = await _searchSongUsecase(param);
  //   if (result.success) {
  //     final previousSearched = state.value;
  //     final newLoaded = result.data!;

  //     state = AsyncData(
  //       SearchedSongMatches(
  //         songs: [...previousSearched?.songs ?? [], ...newLoaded.songs],
  //         mode: newLoaded.mode,
  //       ),
  //     );
  //   }
  //   return result;
  // }
}

final searchSongProvider =
    AsyncNotifierProvider.family<
      SearchSongNotifier,
      List<Song>,
      SearchQueryParams
    >((params) => SearchSongNotifier(params));

// final searchSongProvider =
//     FutureProvider.family<SearchedSongMatches, SearchQueryParams>((
//       ref,
//       param,
//     ) async {
//       final usecase = ref.read(searchSongUsecaseProvider);

//       final snapshot = await usecase(param);

//       if (!snapshot.success) {
//         return Future.error(snapshot.message ?? 'Failed to find song');
//       }

//       return snapshot.data ?? SearchedSongMatches(songs: [], mode: .title);
//     });
