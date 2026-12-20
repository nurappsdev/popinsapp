import '../domain/find_round.dart';

const _cat = FindOption(
  name: 'Cat',
  emoji: '🐱',
  imageAsset: 'assets/images/find_cat.png',
);
const _dog = FindOption(
  name: 'Dog',
  emoji: '🐶',
  imageAsset: 'assets/images/find_dog.png',
);
const _sun = FindOption(
  name: 'Sun',
  emoji: '☀️',
  imageAsset: 'assets/images/find_sun.png',
);
const _rat = FindOption(
  name: 'Rat',
  emoji: '🐭',
  imageAsset: 'assets/images/find_rat.png',
);
const _cow = FindOption(
  name: 'Cow',
  emoji: '🐄',
  imageAsset: 'assets/images/find_cow.png',
);
const _hen = FindOption(
  name: 'Hen',
  emoji: '🐔',
  imageAsset: 'assets/images/find_hen.png',
);
const _fox = FindOption(
  name: 'Fox',
  emoji: '🦊',
  imageAsset: 'assets/images/find_fox.png',
);
const _owl = FindOption(
  name: 'Owl',
  emoji: '🦉',
  imageAsset: 'assets/images/find_owl.png',
);
const _bee = FindOption(
  name: 'Bee',
  emoji: '🐝',
  imageAsset: 'assets/images/find_bee.png',
);
const _ant = FindOption(
  name: 'Ant',
  emoji: '🐜',
  imageAsset: 'assets/images/find_ant.png',
);

/// Find the Friend rounds, exactly as in the sample screens:
/// DOG, SUN, CAT, COW, HEN, RAT, FOX, OWL, BEE, ANT.
const List<FindRound> findTheFriendRounds = [
  FindRound(word: 'DOG', left: _cat, right: _dog),
  FindRound(word: 'SUN', left: _rat, right: _sun),
  FindRound(word: 'CAT', left: _cat, right: _sun),
  FindRound(word: 'COW', left: _cow, right: _sun),
  FindRound(word: 'HEN', left: _hen, right: _cow),
  FindRound(word: 'RAT', left: _rat, right: _sun),
  FindRound(word: 'FOX', left: _fox, right: _sun),
  FindRound(word: 'OWL', left: _cow, right: _owl),
  FindRound(word: 'BEE', left: _fox, right: _bee),
  FindRound(word: 'ANT', left: _cow, right: _ant),
];
