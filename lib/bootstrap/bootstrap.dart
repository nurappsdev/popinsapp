import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/services/tts_service.dart';
import '../main_app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Kids design is portrait: lock rotation so no screen can overflow.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  final ttsService = TtsService();
  await ttsService.init();
  runApp(MainApp(ttsService: ttsService));
}
