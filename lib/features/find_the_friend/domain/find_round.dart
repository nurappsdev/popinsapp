class FindOption {
  const FindOption({
    required this.name,
    required this.emoji,
    required this.imageAsset,
  });

  final String name;
  final String emoji;
  final String imageAsset;
}

class FindRound {
  const FindRound({
    required this.word,
    required this.left,
    required this.right,
  });

  /// Uppercase word shown big on screen, e.g. DOG.
  final String word;
  final FindOption left;
  final FindOption right;

  String get titleName => '${word[0]}${word.substring(1).toLowerCase()}';

  bool isCorrect(FindOption option) => option.name == titleName;

  String get spelling => word.split('').join('. ');
}
