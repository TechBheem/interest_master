import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const InterestMasterApp());
}

class InterestMasterApp extends StatefulWidget {
  const InterestMasterApp({super.key});

  static InterestMasterAppState? of(BuildContext context) {
    return context.findAncestorStateOfType<InterestMasterAppState>();
  }

  @override
  State<InterestMasterApp> createState() => InterestMasterAppState();
}

class InterestMasterAppState extends State<InterestMasterApp> {
  Locale? _locale;

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      locale: _locale,

      supportedLocales: const [
        Locale('en'),
        Locale('te'),
        Locale('hi'),
        Locale('kn'),
        Locale('ta'),
        Locale('bn'),
        Locale('gu'),
        Locale('mr'),
        Locale('ml'),
        Locale('or'),
        Locale('de'),
        Locale('ar'),
      ],

      localizationsDelegates: const [
        AppLocalizations.delegate,

        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      title: 'Interest Master',

      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),

      home: const HomeScreen(),
    );
  }
}
