import 'package:flutter/material.dart';
import 'package:musify/feature/search/presentation/widgets/all_songs.dart';
import 'package:musify/feature/search/presentation/widgets/searched_songs.dart';
import 'package:musify/feature/search/presentation/widgets/song_search_bar.dart';
import 'package:musify/feature/song/widgets/song_selection_bar.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final ValueNotifier<bool> _isTyping = ValueNotifier(false);
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _isTyping.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SongSearchBar(isTyping: _isTyping, searchController: _searchController),
        ValueListenableBuilder(
          valueListenable: _isTyping,
          builder: (context, isTyping, child) {
            if (isTyping) {
              return const Center(child: CircularProgressIndicator());
            }
            return ValueListenableBuilder(
              valueListenable: _searchController,
              builder: (context, value, _) {
                final searchQuery = value.text.trim();
                if (searchQuery.isEmpty) {
                  return const AllSongs();
                } else if (searchQuery.length < 3) {
                  return const Center(child: Text('Type atleast 3 letters'));
                } else {
                  return SearchedSongs(query: searchQuery);
                }
              },
            );
          },
        ),
        const SongSelectionBar(),
      ],
    );
  }
}
