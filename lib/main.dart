import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash.dart';
import 'screens/archive.dart';
import 'screens/listing.dart';

void main() {
  runApp(const SmartrApp());
}

class SmartrApp extends StatelessWidget {
  const SmartrApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF15B077),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'Smartr',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
        chipTheme: ChipThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        ),
      ),
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => const SplashScreen(),
        ArchiveScreen.route: (_) => const ArchiveScreen(),
        ListingScreen.route: (_) => const ListingScreen(),
      },
    );
  }
}