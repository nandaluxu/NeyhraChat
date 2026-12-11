import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'config/app_config.dart';
import 'screens/chat_webview_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppConfig.bgDark,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const NeyhraChatApp());
}

class NeyhraChatApp extends StatefulWidget {
  const NeyhraChatApp({super.key});

  @override
  State<NeyhraChatApp> createState() => _NeyhraChatAppState();
}

class _NeyhraChatAppState extends State<NeyhraChatApp> {
  bool _isDarkShell = true;

  void _toggleShellTheme() {
    setState(() => _isDarkShell = !_isDarkShell);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            _isDarkShell ? Brightness.light : Brightness.dark,
        systemNavigationBarColor:
            _isDarkShell ? AppConfig.bgDark : AppConfig.bgLight,
        systemNavigationBarIconBrightness:
            _isDarkShell ? Brightness.light : Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkShell ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppConfig.bgDark,
        colorScheme: const ColorScheme.dark(
          primary: AppConfig.accent,
          surface: AppConfig.surfaceDark,
        ),
        useMaterial3: true,
      ),
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppConfig.bgLight,
        colorScheme: const ColorScheme.light(
          primary: AppConfig.accent,
          surface: AppConfig.surfaceLight,
        ),
        useMaterial3: true,
      ),
      home: ChatWebViewScreen(
        isDarkShell: _isDarkShell,
        onToggleShellTheme: _toggleShellTheme,
      ),
    );
  }
}
