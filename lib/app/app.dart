import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/theme/app_theme.dart';

class ELibraryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    
    return MaterialApp(
      title: 'eLibrary Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomeScreen(),
    );
  }
}