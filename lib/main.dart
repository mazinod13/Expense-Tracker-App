import 'package:flutter/material.dart';
import 'package:nepali_utils/nepali_utils.dart';

import 'screens/home_shell.dart';
import 'theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Show Bikram Sambat month names in English script (e.g. "Poush").
  NepaliUtils(Language.english);
  runApp(const MonetraApp());
}

class MonetraApp extends StatelessWidget {
  const MonetraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monetra',
      debugShowCheckedModeBanner: false,
      theme: buildMonetraTheme(),
      home: const HomeShell(),
    );
  }
}
