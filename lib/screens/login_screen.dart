import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../utils/user_session.dart';
import '../utils/session_manager.dart';

import '../services/api_service.dart';

import 'bottom_nav_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  String message = "";

  bool isLoading = false;

  Future<void> login() async {

    setState(() {

      isLoading = true;
    });

    try {

      final response = await ApiService.login(

        email: emailController.text.trim(),

        password:
            passwordController.text.trim(),
      );

      print(response);

      // SAVE USER EMAIL
      UserSession.userEmail =
          emailController.text.trim();

      // SAVE LOGIN SESSION
      await SessionManager.saveLogin(

        emailController.text.trim(),
      );

      // NAVIGATE TO MAIN APP
      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (context) =>
              const BottomNavScreen(),
        ),
      );

    } on DioException catch (e) {

      setState(() {

        message =
            e.response?.data.toString() ??
            "Login Failed";
      });

    } catch (e) {

      setState(() {

        message = e.toString();
      });

    } finally {

      setState(() {

        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0F172A),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(25),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 60),

              const Text(

                "Welcome Back 👋",

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 34,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                "Login to continue your fashion journey",

                style: TextStyle(

                  color: Colors.white70,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 50),

              // EMAIL FIELD
              TextField(

                controller: emailController,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  hintText: "Email",

                  hintStyle: const TextStyle(
                    color: Colors.white54,
                  ),

                  prefixIcon: const Icon(

                    Icons.email,

                    color: Colors.white70,
                  ),

                  filled: true,

                  fillColor:
                      const Color(0xFF1E293B),

                  border: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // PASSWORD FIELD
              TextField(

                controller: passwordController,

                obscureText: true,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  hintText: "Password",

                  hintStyle: const TextStyle(
                    color: Colors.white54,
                  ),

                  prefixIcon: const Icon(

                    Icons.lock,

                    color: Colors.white70,
                  ),

                  filled: true,

                  fillColor:
                      const Color(0xFF1E293B),

                  border: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),

                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // LOGIN BUTTON
              SizedBox(

                width: double.infinity,

                height: 60,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color(0xFF8B5CF6),

                    shape: RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                        18,
                      ),
                    ),
                  ),

                  onPressed:
                      isLoading ? null : login,

                  child: isLoading

                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )

                      : const Text(

                          "Login",

                          style: TextStyle(

                            fontSize: 20,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),

              // ERROR MESSAGE
              Center(

                child: Text(

                  message,

                  style: const TextStyle(

                    color: Colors.red,

                    fontSize: 15,
                  ),

                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 30),

              // SIGNUP BUTTON
              Row(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  const Text(

                    "Don't have an account?",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const SignupScreen(),
                        ),
                      );
                    },

                    child: const Text(

                      "Create Account",

                      style: TextStyle(

                        color: Color(0xFF8B5CF6),

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}