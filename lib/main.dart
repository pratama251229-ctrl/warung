import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'constants.dart';
import 'providers/auth_provider.dart';
import 'providers/keranjang_provider.dart';
import 'screens/admin_screen.dart';
import 'screens/home_screen.dart';
import 'screens/keranjang_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/struk_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => KeranjangProvider()),
      ],
      child: const TokoFarhanApp(),
    ),
  );
}

class TokoFarhanApp extends StatelessWidget {
  const TokoFarhanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.namaToko,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 46, 51, 125),
          brightness: Brightness.light,
          primary: const Color.fromARGB(255, 46, 78, 125),
          secondary: const Color(AppConstants.warnaAccentOrange),
          surface: const Color(AppConstants.warnaCardBackground),
          background: const Color(AppConstants.warnaPutih),
          error: const Color(AppConstants.warnaError),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(AppConstants.warnaPutih),
        cardTheme: const CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          color: Color(AppConstants.warnaPutih),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 46, 64, 125),
          foregroundColor: const Color(AppConstants.warnaPutih),
          elevation: 4,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(AppConstants.warnaPutih),
          ),
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: Color(AppConstants.warnaTextDark),
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            color: Color(AppConstants.warnaTextDark),
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(
            color: Color(AppConstants.warnaTextDark),
          ),
          bodyMedium: TextStyle(
            color: Color(AppConstants.warnaTextLight),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(AppConstants.warnaTextLight)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(AppConstants.warnaPrimaryHijau), width: 2),
          ),
          filled: true,
          fillColor: const Color(AppConstants.warnaCardBackground),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/': (_) => const HomeScreen(),
        '/keranjang': (_) => const KeranjangScreen(),
        '/struk': (_) => const StrukScreen(),
        '/admin': (_) => const AdminScreen(),
      },
      onUnknownRoute: (_) => MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }
}
