import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app/app.dart';

void main() async {
  // 1. Initialize Flutter binding correctly
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize dotenv for environment variables
  await dotenv.load(fileName: '.env').catchError((_) {
    // Silently ignore if .env is missing to prevent crashes in CI or environments
    // where variables are injected differently.
  });

  // 3. Initialize Riverpod ProviderScope
  runApp(
    const ProviderScope(
      child: NerizApp(),
    ),
  );
}
