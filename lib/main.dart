import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/field_notes_controller.dart';
import 'core/app_text.dart';
import 'core/app_theme.dart';
import 'pages/field_notes_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FieldNotesController(),
      child: MaterialApp(
        title: AppText.appName,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.seed,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: AppColors.background,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.section,
            foregroundColor: AppColors.ink,
            elevation: 0,
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.ink,
              foregroundColor: AppColors.seed,
              disabledBackgroundColor: AppColors.muted,
              disabledForegroundColor: AppColors.background,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: AppColors.background,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              borderSide: const BorderSide(color: AppColors.ink, width: 1.4),
            ),
          ),
          useMaterial3: true,
        ),
        home: const FieldNotesPage(),
      ),
    );
  }
}
