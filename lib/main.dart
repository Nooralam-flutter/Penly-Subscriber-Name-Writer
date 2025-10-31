import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:penly/Onboarding/Onboarding.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:penly/Authentication/Signup_page.dart';
import 'package:penly/Authentication/login_page.dart';
import 'package:penly/firebase_options.dart';
import 'package:penly/Home_Page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const InitialScreen(),
    );
  }
}

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  bool _isLoading = true;
  Widget _targetScreen = const Scaffold(
    body: Center(
      child: CircularProgressIndicator(),
    ),
  );

  @override
  void initState() {
    super.initState();
    _determineInitialScreen();
  }

  Future<void> _determineInitialScreen() async {
    try {
      // Get onboarding completion status
      final prefs = await SharedPreferences.getInstance();
      bool hasCompletedOnboarding = prefs.getBool('hasCompletedOnboarding') ?? false;

      // Check if user is logged in
      final currentUser = FirebaseAuth.instance.currentUser;

      Widget targetScreen;

      if (!hasCompletedOnboarding) {
        targetScreen = const OnboardingScreen();
      } else if (currentUser != null) {
        targetScreen = const TributeWallScreen();
      } else {
        targetScreen = const LoginPage();
      }

      setState(() {
        _targetScreen = targetScreen;
        _isLoading = false;
      });
    } catch (e) {
      // Fallback to login page if there's an error
      setState(() {
        _targetScreen = const LoginPage();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    )
        : _targetScreen;
  }
}