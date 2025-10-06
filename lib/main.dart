import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger_observer.dart';

import 'application/bind.dart';
import 'theme/theme.dart';
import 'routes/router.dart';
import 'utils/log.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await bind();

  FlutterError.onError = (errorDetails) =>
      talker.handle(errorDetails.exception, errorDetails.stack);
  PlatformDispatcher.instance.onError = (error, stack) {
    talker.handle(error, stack);
    return true;
  };

  FlutterNativeSplash.remove();
  runApp(
    ProviderScope(observers: [TalkerRiverpodObserver()], child: MainApp()),
  );
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final theme = MaterialTheme(TextTheme());

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: String.fromEnvironment('appName'),
      theme: theme.light(),
      darkTheme: theme.dark(),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
      supportedLocales: const [Locale("ja", "JP")],
    );
  }
}
