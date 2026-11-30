import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:musify/feature/search/data/model/search_item.dart';

class SearchModeNotifier extends Notifier<SearchMode> {
  @override
  SearchMode build() {
    return .title;
  }

  void changeSearchMode(SearchMode mode) {
    state = mode;
  }
}

final searchModeProvider = NotifierProvider(() => SearchModeNotifier());
