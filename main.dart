import 'package:flutter/material.dart';
import 'package:luggage_share_mvp/screens/auth_screen.dart';
import 'package:luggage_share_mvp/screens/dashboard.dart';
import 'package:luggage_share_mvp/services/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LuggageShareApp());
}

class LuggageShareApp extends StatelessWidget {
  const LuggageShareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luggage Share (MVP)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4C1D95)), // plum-ish
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF3B0A45), // deep burgundy/plum
        textTheme: ThemeData.dark().textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, foregroundColor: Colors.white, elevation: 0),
      ),
      home: const RootGate(),
    );
  }
}

class RootGate extends StatefulWidget {
  const RootGate({super.key});
  @override
  State<RootGate> createState() => _RootGateState();
}

class _RootGateState extends State<RootGate> {
  final AppState state = AppState.instance;

  @override
  void initState() {
    super.initState();
    state.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (_, __) {
        if (state.isLoggedIn) {
          return const Dashboard();
        } else {
          return const AuthScreen();
        }
      },
    );
  }
}
