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
  bool matchesSpeech(String heard) {
    final clean = heard.toLowerCase().replaceAll(RegExp(r'[^a-z ]'), ' ');
    final words = clean.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    if (words.contains(word.toLowerCase())) return true;
    // Spelled out loud, e.g. "c a t".
    final letters = words.where((w) => w.length == 1).join();
    return letters == word.toLowerCase();
  }
}
