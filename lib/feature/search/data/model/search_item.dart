import 'package:musify/core/extension/list_extention.dart';
import 'package:musify/core/extension/string_extention.dart';
import 'package:musify/core/utils/model_helper.dart';
import 'package:musify/feature/song/data/models/song.dart';

enum SearchMode {
  title('titleTokens'),
  artist('artistTokens'),
  movie('movieTokens'),
  album('albumTokens'),
  genre('genreTokens'),
  language('languageTokens'),
  mood('moodTokens'),
  tag('tagTokens');

  final String fieldName;
  const SearchMode(this.fieldName);
}

class SearchItem {
  final String title;
  final String songId;
  final List<String> titleTokens;
  final List<String> artistTokens;
  final List<String> movieTokens;
  final List<String> albumTokens;
  final List<String> genreTokens;
  final List<String> languageTokens;
  final List<String> moodTokens;
  final List<String> tagTokens;

  SearchItem({
    required this.title,
    required this.songId,
    required this.titleTokens,
    required this.artistTokens,
    required this.movieTokens,
    required this.albumTokens,
    required this.genreTokens,
    required this.languageTokens,
    required this.moodTokens,
    required this.tagTokens,
  });

  static List<SongMatchResult> fromSearchedItems({
    required SearchMode mode,
    required List<String> queryTokens,
    required List<SearchItem> searchItems,
  }) {
    final uniqueQueryTokens = queryTokens.toSet();
    if (uniqueQueryTokens.isEmpty) {
      return [];
    }
    List<SongMatchResult> searchedSongs = [];
    for (final item in searchItems) {
      final itemToken = item.getToken(mode).toSet();
      final matchedTokens = uniqueQueryTokens.intersection(itemToken);

      final matchCount = matchedTokens.length;

      searchedSongs.add(
        SongMatchResult(
          item: item,
          matchCount: matchCount,
          matchPercentage: (matchCount / uniqueQueryTokens.length) * 100,
        ),
      );
    }

    searchedSongs.sort((a, b) {
      // First priority: More matching tokens.
      final countComparison = b.matchCount.compareTo(a.matchCount);

      if (countComparison != 0) {
        return countComparison;
      }

      // Second priority: Higher match percentage.
      return b.matchPercentage.compareTo(a.matchPercentage);
    });

    return searchedSongs;
  }

  factory SearchItem.fromFirebase(Map<String, dynamic> searchItem) {
    return SearchItem(
      title: searchItem['title'],
      songId: searchItem['songId'],
      titleTokens: parseStringList(searchItem['titleTokens']),
      artistTokens: parseStringList(searchItem['artistTokens']),
      movieTokens: parseStringList(searchItem['movieTokens']),
      albumTokens: parseStringList(searchItem['albumTokens']),
      genreTokens: parseStringList(searchItem['genreTokens']),
      languageTokens: parseStringList(searchItem['languageTokens']),
      moodTokens: parseStringList(searchItem['moodTokens']),
      tagTokens: parseStringList(searchItem['tagTokens']),
    );
  }

  List<String> getToken(SearchMode mode) {
    return switch (mode) {
      SearchMode.title => titleTokens,

      SearchMode.artist => artistTokens,

      SearchMode.movie => movieTokens,

      SearchMode.album => albumTokens,

      SearchMode.genre => genreTokens,

      SearchMode.language => languageTokens,

      SearchMode.mood => moodTokens,

      SearchMode.tag => tagTokens,
    };
  }

  static Map<String, dynamic> createSearchItem(Song song) {
    // Tokenize title
    List<String> titleTokens = song.title.tokenize;
    List<String> artistTokens = song.artists
        .map((artist) => artist.name)
        .toList()
        .tokenize;
    List<String> movieTokens = song.context.movie?.name.tokenize ?? [];
    List<String> albumTokens = song.album?.name.tokenize ?? [];
    List<String> genreTokens = song.classification.genres.tokenize;
    List<String> languageTokens = song.classification.languages.tokenize;
    List<String> moodTokens = song.classification.moods.tokenize;
    List<String> tagTokens = song.classification.tags.tokenize;

    SearchItem item = SearchItem(
      songId: song.id,
      title: song.title,
      titleTokens: titleTokens,
      artistTokens: artistTokens,
      movieTokens: movieTokens,
      albumTokens: albumTokens,
      genreTokens: genreTokens,
      languageTokens: languageTokens,
      moodTokens: moodTokens,
      tagTokens: tagTokens,
    );
    return item.toFirebase();
  }

  Map<String, dynamic> toFirebase() {
    return {
      'title': title.toLowerCase(),
      'songId': songId,
      'titleTokens': titleTokens,
      'artistTokens': artistTokens,
      'movieTokens': movieTokens,
      'albumTokens': albumTokens,
      'genreTokens': genreTokens,
      'languageTokens': languageTokens,
      'moodTokens': moodTokens,
      'tagTokens': tagTokens,
    };
  }
}

class SongMatchResult {
  final SearchItem item;
  final int matchCount;
  final double matchPercentage;

  SongMatchResult({
    required this.item,
    required this.matchCount,
    required this.matchPercentage,
  });
}
