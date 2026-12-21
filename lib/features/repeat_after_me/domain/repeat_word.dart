class RepeatWord {
  const RepeatWord({required this.word, required this.imageAsset});

  /// Uppercase word, e.g. CAT.
  final String word;
  final String imageAsset;

  String get titleName => '${word[0]}${word.substring(1).toLowerCase()}';

  /// C • A • T
  String get dottedSpelling => word.split('').join(' • ');

  /// "C-c-cat!"
  String get phonics =>
      '"${word[0]}-${word[0].toLowerCase()}-${word.toLowerCase()}!"';

  /// Spoken correct spelling: "C. A. T. Cat!"
  String get spokenSpelling => '${word.split('').join('. ')}. $titleName!';

  /// True when what the child said matches this word or its spelling.
  /// Speech recognition often hears a close sound for a short word
  /// (cat -> kat/chat), so a one-letter difference in the same
  /// first/last sound still counts, but a different word does not.
  bool matchesSpeech(String heard) {
    final target = word.toLowerCase();
    final clean = heard.toLowerCase().replaceAll(RegExp(r'[^a-z ]'), ' ');
    final words = clean
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.contains(target)) return true;
    // Spelled out loud, e.g. "c a t".
    final letters = words.where((w) => w.length == 1).join();
    if (letters == target) return true;
    // Common recognition mishears of these exact words.
    const mishears = {
      'cat': ['kat', 'chat', 'cut', 'cats'],
      'dog': ['dock', 'dogs', 'dawg'],
      'rat': ['ratz', 'rats', 'wrap'],
      'sun': ['son', 'sunn', 'suns'],
      'cow': ['cows', 'kow'],
      'fox': ['box', 'foxes'],
      'owl': ['owls', 'owel'],
      'bee': ['be', 'bea', 'bees'],
      'hen': ['hens', 'henn'],
      'ant': ['ants', 'aunt', 'and'],
    };
    final allowed = mishears[target] ?? const [];
    return words.any(allowed.contains);
  }
}
