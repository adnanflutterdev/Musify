import 'package:musify/core/extension/list_extention.dart';

extension StringExtention on String {
  String capitalizeString(String string) {
    final wordList = string.split(' ');
    List<String> capitalizedString = [];

    for (String s in wordList) {
      if (s.isNotEmpty) {
        if (s.length == 1) {
          capitalizedString.add(s.toUpperCase());
        } else {
          capitalizedString.add('${s[0].toUpperCase()}${s.substring(1)}');
        }
      }
    }

    return capitalizedString.join(' ');
  }

  List<String> tokenizeString(String text) {
    List<String> textTokens = text
        .toLowerCase()
        .trim()
        .split(RegExp(r'[^a-zA-Z0-9]+'))
        .tokenize;

    return textTokens;
  }

  String get capitalize => capitalizeString(this);
  List<String> get tokenize => tokenizeString(this);
}
