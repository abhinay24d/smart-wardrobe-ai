import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

import 'utils/session_manager.dart';
import 'utils/user_session.dart';

void main() {

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Smart Wardrobe AI',

      theme: ThemeData(

        primarySwatch: Colors.deepPurple,
      ),

      home: const CheckLoginScreen(),
    );
  }
}

class CheckLoginScreen
    extends StatefulWidget {

  const CheckLoginScreen({super.key});

  @override
  State<CheckLoginScreen> createState() =>
      _CheckLoginScreenState();
}

class _CheckLoginScreenState
    extends State<CheckLoginScreen> {

  bool isLoading = true;

  bool isLoggedIn = false;

  @override
  void initState() {

    super.initState();

    checkLogin();
  }

  Future<void> checkLogin() async {

    bool loginStatus =
        await SessionManager.isLoggedIn();

    if (loginStatus) {

      String email =
          await SessionManager.getEmail();

      UserSession.userEmail = email;
    }

    setState(() {

      isLoggedIn = loginStatus;

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    if (isLoading) {

      return const Scaffold(

        backgroundColor:
            Color(0xFF0F172A),

        body: Center(

          child: CircularProgressIndicator(),
        ),
      );
    }

    return isLoggedIn

        ? const HomeScreen()

        : const LoginScreen();
  }
}