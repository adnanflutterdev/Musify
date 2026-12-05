import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:musify/core/extension/string_extention.dart';
import 'package:musify/feature/search/data/model/search_item.dart';

class SearchSongDataSource {
  final FirebaseFirestore firestore;
  SearchSongDataSource(this.firestore);

  String _lastQuery = '';
  DocumentSnapshot<Map<String, dynamic>>? _lastDocument;

  Future<List<SongMatchResult>> searchSong({
    required String query,
    required SearchMode mode,
  }) async {
    final queryTokens = query.tokenize;
    if (queryTokens.isEmpty) {
      return [];
    }
    Query<Map<String, dynamic>> newDocument = firestore
        .collection('searchSong')
        .where(mode.fieldName, arrayContainsAny: queryTokens)
        .orderBy('title')
        .limit(30);
    if ((query == _lastQuery || query.isEmpty) && _lastDocument != null) {
      newDocument = newDocument.startAfterDocument(_lastDocument!);
    }
    final snapshots = await newDocument.get();
    _lastQuery = query;
    if (snapshots.docs.isNotEmpty) {
      _lastDocument = snapshots.docs.last;
    }
    List<SearchItem> searchItems = snapshots.docs
        .map((item) => SearchItem.fromFirebase(item.data()))
        .toList();

    return SearchItem.fromSearchedItems(
      mode: mode,
      queryTokens: queryTokens,
      searchItems: searchItems,
    );
  }
}
