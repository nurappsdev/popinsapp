# Popin App

Popin interactive kids learning gaming app (Flutter).

## Current scope
**Tap the Sound A-J** screens from Figma:
- Big colorful letter, sky background, progress bar and stars
- **TAP TO HEAR** button speaks the question (text-to-speech)
- Two picture options; correct = green check + voice praise + next letter,
  wrong = red cross + "Try again" voice
- Completion dialog after J with Play Again

Pairs (Figma): A Strawberry/Apple, B Cat/Banana, C Carrot/Orange,
D Apple/Dog, E Blueberry/Orange, F Blueberry/Fig, G Grapes/Apple,
H Nut/Carrot, I Ice cream/Orange, J Lemon/Jackfruit.

> Note: in the Figma pairs for E (Blueberry/Orange) and H (Nut/Carrot)
> neither option starts with the letter, so the first option is treated as
> correct. Change `correctName` in
> `lib/features/tap_the_sound/data/letter_data.dart` if needed.

## Structure (clean architecture)
```
lib/
  main.dart
  main_app.dart
  bootstrap/bootstrap.dart
  core/theme/app_theme.dart
  core/services/tts_service.dart
  features/tap_the_sound/
    data/letter_data.dart
    domain/letter_item.dart
    presentation/tap_the_sound_screen.dart
    presentation/widgets/option_card.dart
  shared/
assets/images, assets/sounds, assets/icons
```

## Run
```bash
git pull
flutter pub get
flutter run
```
