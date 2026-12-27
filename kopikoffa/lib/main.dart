import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/koffa_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const KopiKoffaApp());
}

class KopiKoffaApp extends StatelessWidget {
  const KopiKoffaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<KoffaProvider>(
      create: (_) => KoffaProvider(),
      child: MaterialApp(
        title: 'Kopi Koffa',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}
