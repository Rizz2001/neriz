import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

/// Global provider for Logger.
/// Use this provider to log messages across the application without instantiating
/// Logger multiple times.
final loggerProvider = Provider<Logger>((ref) {
  return Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 80,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.none,
    ),
    // Configured to only print warnings and errors in release mode,
    // and all levels in debug mode, avoiding unnecessary logs.
    level: Level.debug,
  );
});
