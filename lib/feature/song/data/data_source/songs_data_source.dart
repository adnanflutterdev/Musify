import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:musify/feature/song/data/models/song.dart';

class SongsDataSource {
  final FirebaseFirestore firestore;

  SongsDataSource(this.firestore);

  DocumentSnapshot<Map<String, dynamic>>? _lastDocument;

  Future<List<Song>> loadSongs(int limit) async {
    Query<Map<String, dynamic>> query = firestore
        .collection('songs')
        .orderBy('title')
        .limit(limit);

    if (_lastDocument != null) {
      query = query.startAfterDocument(_lastDocument!);
    }

    final songs = await query.get();

    if (songs.docs.isNotEmpty) {
      _lastDocument = songs.docs.last;
    }

    return songs.docs.map((song) => Song.fromFirebase(song.data())).toList();
  }

  Future<List<Song>> getSongsByIds(List<String> songIds) async {
    final snapshots = await firestore
        .collection('songs')
        .where(FieldPath.documentId, whereIn: songIds.take(30))
        .get();

    Map<String, Song> docs = {
      for (final song in snapshots.docs)
        song.id: Song.fromFirebase(song.data()),
    };

    return songIds
        .where((id) => docs.containsKey(id))
        .map((id) => docs[id]!)
        .toList();
  }
}
