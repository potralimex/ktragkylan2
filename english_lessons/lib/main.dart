// main.dart
// Entry point của ứng dụng EnglishPro

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'utils/app_theme.dart';
import 'screens/lesson_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Cấu hình status bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const EnglishProApp());
}

class EnglishProApp extends StatefulWidget {
  const EnglishProApp({super.key});

  @override
  State<EnglishProApp> createState() => _EnglishProAppState();
}

class _EnglishProAppState extends State<EnglishProApp> {
  // ValueNotifier để quản lý theme mode toàn app
  final ValueNotifier<ThemeMode> _themeModeNotifier =
      ValueNotifier(ThemeMode.light);

  @override
  void dispose() {
    _themeModeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeModeNotifier,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'EnglishPro',
          debugShowCheckedModeBanner: false,

          // ─── Themes ─────────────────────────────────────────────────────
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,

          // ─── Home Screen ─────────────────────────────────────────────────
          home: LessonListScreen(
            themeModeNotifier: _themeModeNotifier,
          ),
        );
      },
    );
  }
}
