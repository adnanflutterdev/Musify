import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/core/widgets/async_when.dart';
import 'package:musify/core/widgets/snack_bars.dart';
import 'package:musify/feature/search/domain/usecase/search_song_usecase.dart';
import 'package:musify/feature/search/presentation/providers/search_mode_provider.dart';
import 'package:musify/feature/search/presentation/providers/search_song_providers.dart';
import 'package:musify/feature/search/presentation/widgets/build_songs_list.dart';

class SearchedSongs extends ConsumerStatefulWidget {
  const SearchedSongs({super.key, required this.query});
  final String query;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SearchedSongs();
}

class _SearchedSongs extends ConsumerState<SearchedSongs> {
  bool _hasReachedEnd = false;
  late SearchQueryParams params;
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _isLoadingNewSongs = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    final mode = ref.watch(searchModeProvider);
    params = (query: widget.query, mode: mode);

    _scrollController.addListener(_listener);
  }

  void _listener() async {
    if (!_hasReachedEnd &&
        (_scrollController.offset ==
            _scrollController.position.maxScrollExtent)) {
      _isLoadingNewSongs.value = true;

      final result = await ref
          .read(searchSongProvider(params).notifier)
          .loadMoreSearchedSongs();

      if (!result.success && mounted) {
        showAppSnackbar(
          context: context,
          message: result.message ?? 'No more songs',
        );
        _hasReachedEnd = true;
      }

      _isLoadingNewSongs.value = false;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(searchModeProvider);
    params = (query: widget.query, mode: mode);
    final searchSongRef = ref.watch(searchSongProvider(params));
    return Expanded(
      child: AsyncWhen(
        value: searchSongRef,
        onData: (data) {
          if (data.isEmpty) {
            return const Center(child: Text('No Songs Found'));
          }
          return Column(
            children: [
              BuildSongsList(songs: data, scrollController: _scrollController),
              ValueListenableBuilder(
                valueListenable: _isLoadingNewSongs,
                builder: (context, isLoadingMore, _) {
                  if (isLoadingMore) {
                    return const Center(child: CircularProgressIndicator());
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
