import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const StyleMatchApp());
}

class StyleMatchApp extends StatelessWidget {
  const StyleMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StyleMatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        primaryColor: const Color(0xFF0E8A41), // Primary Green
        scaffoldBackgroundColor: const Color(0xFFF5F9F6), // Background
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF0E8A41), // Primary Green
          primaryContainer: Color(0xFF064F27), // Dark Green
          secondary: Color(0xFF064F27), // Dark Green
          surface: Colors.white,
          background: Color(0xFFF5F9F6), // Background
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          shadowColor: Colors.black.withOpacity(0.06),
          color: Colors.white,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF0E8A41),
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Color(0xFF0E8A41)),
          titleTextStyle: GoogleFonts.poppins(
            color: const Color(0xFF1A1A1A),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0E8A41),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          const TextTheme(
            headlineLarge: TextStyle(
              color: Color(0xFF1A1A1A),
              fontWeight: FontWeight.w700,
              fontSize: 32,
            ),
            headlineMedium: TextStyle(
              color: Color(0xFF1A1A1A),
              fontWeight: FontWeight.w700,
              fontSize: 24,
            ),
            headlineSmall: TextStyle(
              color: Color(0xFF1A1A1A),
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
            bodyLarge: TextStyle(
              color: Color(0xFF1A1A1A),
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
            bodyMedium: TextStyle(
              color: Color(0xFF1A1A1A),
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
            bodySmall: TextStyle(
              color: Color(0xFF666666),
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
