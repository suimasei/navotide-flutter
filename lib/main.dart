import 'dart:async';
import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

part 'models/app_data.dart';
part 'screens/auth_screen.dart';
part 'screens/home_screen.dart';
part 'screens/dashboard_screen.dart';
part 'screens/map_screen.dart';
part 'screens/alerts_screen.dart';
part 'screens/settings_screen.dart';
part 'widgets/auth_widgets.dart';
part 'widgets/operations_widgets.dart';

const navy = Color(0xFF1E3A6D);
const blue = Color(0xFF2568A0);
const deepBlue = Color(0xFF19457A);
const sky = Color(0xFF38BDF8);
const page = Color(0xFFEEF3F9);
const ink = Color(0xFF111827);
const muted = Color(0xFF64748B);
const green = Color(0xFF2E7D32);
const amber = Color(0xFFD97706);
const red = Color(0xFFC62828);

void main() => runApp(const NavoTideApp());

class NavoTideApp extends StatelessWidget {
  const NavoTideApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'NavoTide',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Arial',
          scaffoldBackgroundColor: page,
          colorScheme: ColorScheme.fromSeed(seedColor: blue, primary: blue),
          appBarTheme: const AppBarTheme(
            backgroundColor: navy,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const AuthScreen(),
      );
}
