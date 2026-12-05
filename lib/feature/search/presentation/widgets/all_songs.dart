import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/const/app_spacing.dart';
import 'package:musify/core/widgets/async_when.dart';
import 'package:musify/core/widgets/snack_bars.dart';
import 'package:musify/feature/search/presentation/widgets/build_songs_list.dart';
import 'package:musify/feature/song/providers/songs_provider.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:musify/feature/search/data/model/search_item.dart';

class AllSongs extends ConsumerStatefulWidget {
  const AllSongs({super.key});

  @override
  ConsumerState<AllSongs> createState() => _SearchedSongsState();
}

class _SearchedSongsState extends ConsumerState<AllSongs> {
  bool _hasReachedEnd = false;
  final ValueNotifier<bool> _isLoadingNewSongs = ValueNotifier(false);
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (!_isLoadingNewSongs.value && !_hasReachedEnd) {
        if (_scrollController.offset ==
            _scrollController.position.maxScrollExtent) {
          _isLoadingNewSongs.value = true;
          loadMoreSongs();
        }
      }
    });
  }

  Future<void> loadMoreSongs() async {
    final songsNotifier = ref.read(songsProvider.notifier);

    final result = await songsNotifier.loadMoreSongs();

    if (!result.success && mounted) {
      showAppSnackbar(
        context: context,
        type: result.success ? .success : .error,
        message: result.message ?? '',
      );
      _hasReachedEnd = true;
    }

    _isLoadingNewSongs.value = false;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final songsRef = ref.watch(songsProvider);

    return Expanded(
      child: AsyncWhen(
        value: songsRef,
        onData: (songs) {
          if (songs.isEmpty) {
            return const Text('No Songs Found');
          }
          return Column(
            children: [
              //
              // IconButton(
              //   onPressed: () {
              //     final col = FirebaseFirestore.instance.collection(
              //       'searchSong',
              //     );
              //     for (final s in songs) {
              //       col.doc(s.id).set(SearchItem.createSearchItem(s));
              //     }
              //   },
              //   icon: const Icon(Icons.get_app, size: 40),
              // ),
              //
              BuildSongsList(songs: songs, scrollController: _scrollController),
              ValueListenableBuilder(
                valueListenable: _isLoadingNewSongs,
                builder: (context, value, child) {
                  if (value) {
                    return const Column(
                      children: [
                        AppSpacing.h16,
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: CircularProgressIndicator(),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
