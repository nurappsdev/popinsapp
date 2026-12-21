import 'package:flutter/material.dart';

import '../core/services/tts_service.dart';
import '../main_app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final ttsService = TtsService();
  await ttsService.init();
  runApp(MainApp(ttsService: ttsService));
}
