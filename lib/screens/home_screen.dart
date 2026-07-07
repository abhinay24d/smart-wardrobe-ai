import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../utils/session_manager.dart';

import 'login_screen.dart';
import 'upload_screen.dart';
import 'wardrobe_screen.dart';
import 'recommendation_screen.dart';
import 'match_outfit_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0F172A),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // HEADER
              Row(

                children: [

                  Expanded(

                    child: Text(

                      "Smart Wardrobe AI",

                      overflow:
                          TextOverflow.ellipsis,

                      style: const TextStyle(

                        color: Colors.white,

                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  IconButton(

                    onPressed: () async {

                      await SessionManager.logout();

                      Navigator.pushAndRemoveUntil(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const LoginScreen(),
                        ),

                        (route) => false,
                      );
                    },

                    icon: const Icon(

                      Icons.logout,

                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // HERO SECTION
              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(25),

                decoration: BoxDecoration(

                  gradient:
                      const LinearGradient(

                    colors: [

                      Color(0xFF6C63FF),

                      Color(0xFF8B5CF6),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    30,
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: const [

                    Text(

                      "AI-Powered Fashion",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 30,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(

                      "Get personalized outfit recommendations and elevate your style.",

                      style: TextStyle(

                        color: Colors.white70,

                        fontSize: 16,

                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // FEATURES TITLE
              const Text(

                "Features",

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 26,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // FEATURE GRID
              GridView.count(

                crossAxisCount: 2,

                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 15,

                mainAxisSpacing: 15,

                childAspectRatio: 1,

                children: [

                  buildFeatureCard(

                    context,

                    icon: Icons.upload,

                    title: "Upload Outfit",

                    color: Colors.deepPurple,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const UploadScreen(),
                        ),
                      );
                    },
                  ),

                  buildFeatureCard(

                    context,

                    icon: Icons.checkroom,

                    title: "View Wardrobe",

                    color: Colors.blue,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const WardrobeScreen(),
                        ),
                      );
                    },
                  ),

                  buildFeatureCard(

                    context,

                    icon: Icons.auto_awesome,

                    title: "AI Looks",

                    color: Colors.green,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const RecommendationScreen(),
                        ),
                      );
                    },
                  ),

                  buildFeatureCard(

                    context,

                    icon: Icons.style,

                    title:
                        "Complete Outfit",

                    color: Colors.orange,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (context) =>
                              const MatchOutfitScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // STYLE TIP
              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color:
                      const Color(0xFF1E293B),

                  borderRadius:
                      BorderRadius.circular(
                    25,
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: const [

                    Text(

                      "AI Style Tip",

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 22,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(

                      "Combine light colors with dark shades to create a premium modern fashion look.",

                      style: TextStyle(

                        color: Colors.white70,

                        fontSize: 16,

                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  // FEATURE CARD
  Widget buildFeatureCard(

    BuildContext context, {

    required IconData icon,

    required String title,

    required Color color,

    required VoidCallback onTap,

  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          color:
              const Color(0xFF1E293B),

          borderRadius:
              BorderRadius.circular(25),

          boxShadow: [

            BoxShadow(

              color:
                  color.withOpacity(0.3),

              blurRadius: 15,

              offset: const Offset(
                0,
                8,
              ),
            ),
          ],
        ),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            CircleAvatar(

              radius: 30,

              backgroundColor:
                  color.withOpacity(0.2),

              child: Icon(

                icon,

                color: color,

                size: 30,
              ),
            ),

            const SizedBox(height: 15),

            Text(

              title,

              style: const TextStyle(

                color: Colors.white,

                fontSize: 18,

                fontWeight:
                    FontWeight.bold,
              ),

              textAlign:
                  TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}