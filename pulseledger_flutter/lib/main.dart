// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/auth_gate.dart';
import 'screens/home_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const PulseLedgerApp());
}

class PulseLedgerApp extends StatefulWidget {
  const PulseLedgerApp({super.key});

  @override
  State<PulseLedgerApp> createState() => _PulseLedgerAppState();
}

class _PulseLedgerAppState extends State<PulseLedgerApp> {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeData _buildTheme(Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF4F46E5),
        brightness: brightness,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: brightness == Brightness.dark
                ? const Color(0xFF2E364A)
                : const Color(0xFFE2E8F0),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PulseLedger — Personal Finance & Subscriptions',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: AuthGate(
        child: HomeShell(
          onThemeChanged: (dark) {
            final target = dark ? ThemeMode.dark : ThemeMode.light;
            if (_themeMode != target) {
              setState(() => _themeMode = target);
            }
          },
        ),
      ),
    );
  }
}
