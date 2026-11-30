extension ListExtention on List<String> {
  List<String> tokenizeList(List<String> list) {
    Set<String> textTokens = {};
    List<String> splittedString = [];

    for (String s in list) {
      splittedString.addAll(s.toLowerCase().split(RegExp(r'[^a-zA-Z0-9]+')));
    }

    for (String s in splittedString) {
      if (s.isEmpty) {
        continue;
      }
      if (s.length <= 3) {
        textTokens.add(s);
        continue;
      }

      for (int i = 0; i < s.length; i++) {
        for (int j = i + 3; j <= s.length; j++) {
          textTokens.add(s.substring(i, j));
        }
      }
    }

    return textTokens.toList();
  }

  String stringifyList(List<String> str) {
    if (str.isEmpty) return '';

    if (str.length == 1) return str.first;

    if (str.length == 2) return str.join(' and ');

    return '${str.sublist(0, str.length - 1).join(', ')} and ${str.last}';
  }

  List<String> get tokenize => tokenizeList(this);
  String get stringify => stringifyList(this);
}
