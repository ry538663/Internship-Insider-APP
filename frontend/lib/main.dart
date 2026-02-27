import 'package:flutter/material.dart';
import 'core/theme/app_colors.dart';
import 'ui/screens/home/home_screen.dart';

void main() {
  runApp(const InternshipInsiderApp());
}

class InternshipInsiderApp extends StatelessWidget {
  const InternshipInsiderApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Internship Insider',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primaryRed,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          foregroundColor: AppColors.textMain,
          iconTheme: IconThemeData(color: AppColors.textMain),
        ),
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryRed,
          surface: AppColors.surface,
          background: AppColors.background,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
