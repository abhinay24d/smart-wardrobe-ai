import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import '../services/api_service.dart';

class SignupScreen extends StatefulWidget {

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> signup() async {

    // VALIDATION
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Please fill all fields",
          ),
        ),
      );

      return;
    }

    setState(() {

      isLoading = true;
    });

    try {

      print("SIGNUP STARTED");

      final response =
          await ApiService.register(

        name:
            nameController.text.trim(),

        email:
            emailController.text.trim(),

        password:
            passwordController.text.trim(),
      );

      print("SIGNUP SUCCESS");
      print(response);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Account Created Successfully",
          ),
        ),
      );

      Navigator.pop(context);

    } on DioException catch (e) {

      print("SIGNUP ERROR");
      print(e.response?.data);

      String errorMessage =
          "Signup Failed";

      if (e.response != null &&
          e.response?.data != null) {

        if (e.response?.data is Map &&
            e.response?.data["detail"] !=
                null) {

          errorMessage =
              e.response!.data["detail"]
                  .toString();

        } else {

          errorMessage =
              e.response!.data.toString();
        }
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(errorMessage),
        ),
      );

    } catch (e) {

      print("OTHER ERROR");
      print(e);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {

      isLoading = false;
    });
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

              IconButton(

                onPressed: () {

                  Navigator.pop(context);
                },

                icon: const Icon(

                  Icons.arrow_back,

                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(

                "Create Account",

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 40,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                "Join Smart Wardrobe AI",

                style: TextStyle(

                  color: Colors.white70,

                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 50),

              buildTextField(

                controller: nameController,

                hint: "Name",

                icon: Icons.person,
              ),

              const SizedBox(height: 25),

              buildTextField(

                controller: emailController,

                hint: "Email",

                icon: Icons.email,
              ),

              const SizedBox(height: 25),

              buildTextField(

                controller:
                    passwordController,

                hint: "Password",

                icon: Icons.lock,

                isPassword: true,
              ),

              const SizedBox(height: 40),

              GestureDetector(

                onTap: isLoading
                    ? null
                    : signup,

                child: Container(

                  height: 60,

                  width: double.infinity,

                  decoration: BoxDecoration(

                    gradient:
                        const LinearGradient(

                      colors: [

                        Color(0xFF7C3AED),

                        Color(0xFFD946EF),
                      ],
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),

                    boxShadow: [

                      BoxShadow(

                        color: Colors.purple
                            .withOpacity(0.5),

                        blurRadius: 20,

                        offset:
                            const Offset(
                          0,
                          10,
                        ),
                      ),
                    ],
                  ),

                  child: Center(

                    child: isLoading

                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )

                        : const Text(

                            "Create Account",

                            style: TextStyle(

                              color:
                                  Colors.white,

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({

    required TextEditingController
        controller,

    required String hint,

    required IconData icon,

    bool isPassword = false,

  }) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white
            .withOpacity(0.08),

        borderRadius:
            BorderRadius.circular(20),

        border: Border.all(

          color: Colors.white24,
        ),
      ),

      child: TextField(

        controller: controller,

        obscureText: isPassword,

        style: const TextStyle(
          color: Colors.white,
        ),

        decoration: InputDecoration(

          border: InputBorder.none,

          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 20,
          ),

          prefixIcon: Icon(

            icon,

            color: Colors.white70,
          ),

          hintText: hint,

          hintStyle: const TextStyle(

            color: Colors.white54,
          ),
        ),
      ),
    );
  }
}