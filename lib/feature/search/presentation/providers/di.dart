import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/di/di.dart';
import 'package:musify/feature/search/data/data_source/search_song_data_source.dart';
import 'package:musify/feature/search/data/repository/search_song_repository_impl.dart';
import 'package:musify/feature/search/domain/usecase/search_song_usecase.dart';

final searchSongDataSourceProvider = Provider((ref) {
  final firestore = ref.read(firestoreProvider);
  return SearchSongDataSource(firestore);
});

final searchSongRepositoryProvider = Provider((ref) {
  final searchSongDataSource = ref.read(searchSongDataSourceProvider);
  return SearchSongRepositoryImpl(searchSongDataSource);
});

final searchSongUsecaseProvider = Provider((ref) {
  final searchSongRepository = ref.read(searchSongRepositoryProvider);
  return SearchSongUsecase(searchSongRepository);
});
