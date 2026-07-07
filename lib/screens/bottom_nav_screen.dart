import 'package:flutter/material.dart';

import 'favorites_screen.dart';
import '../utils/session_manager.dart';

import 'login_screen.dart';
import 'home_screen.dart';
import 'wardrobe_screen.dart';
import 'recommendation_screen.dart';

class BottomNavScreen
    extends StatefulWidget {

  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() =>
      _BottomNavScreenState();
}

class _BottomNavScreenState
    extends State<BottomNavScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [

    const HomeScreen(),

    const WardrobeScreen(),

    const RecommendationScreen(),

    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0F172A),

      body: IndexedStack(

        index: currentIndex,

        children: screens,
      ),

      bottomNavigationBar: Container(

        decoration: BoxDecoration(

          color:
              const Color(0xFF1E293B),

          borderRadius:
              const BorderRadius.only(

            topLeft: Radius.circular(25),

            topRight: Radius.circular(25),
          ),

          boxShadow: [

            BoxShadow(

              color:
                  Colors.black.withOpacity(
                0.3,
              ),

              blurRadius: 20,
            ),
          ],
        ),

        child: ClipRRect(

          borderRadius:
              const BorderRadius.only(

            topLeft: Radius.circular(25),

            topRight: Radius.circular(25),
          ),

          child: BottomNavigationBar(

            currentIndex: currentIndex,

            onTap: (index) {

              setState(() {

                currentIndex = index;
              });
            },

            backgroundColor:
                const Color(0xFF1E293B),

            selectedItemColor:
                const Color(0xFF8B5CF6),

            unselectedItemColor:
                Colors.white54,

            type:
                BottomNavigationBarType.fixed,

            elevation: 0,

            selectedLabelStyle:
                const TextStyle(

              fontWeight: FontWeight.bold,
            ),

            items: const [

              BottomNavigationBarItem(

                icon: Icon(Icons.home),

                label: "Home",
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.checkroom),

                label: "Wardrobe",
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.auto_awesome),

                label: "AI Looks",
              ),

              BottomNavigationBarItem(

                icon: Icon(Icons.person),

                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// PROFILE SCREEN
class ProfileScreen
    extends StatelessWidget {

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0F172A),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.all(25),

            child: Column(

              children: [

                const SizedBox(height: 20),

                // PROFILE IMAGE
                Container(

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    boxShadow: [

                      BoxShadow(

                        color: Colors.deepPurple
                            .withOpacity(0.5),

                        blurRadius: 25,
                      ),
                    ],
                  ),

                  child: const CircleAvatar(

                    radius: 60,

                    backgroundColor:
                        Color(0xFF8B5CF6),

                    child: Icon(

                      Icons.person,

                      size: 70,

                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(

                  "Smart Wardrobe User",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 28,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(

                  "AI Fashion Enthusiast",

                  style: TextStyle(

                    color: Colors.white70,

                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 20),

                // AI BADGE
                Container(

                  padding:
                      const EdgeInsets.symmetric(

                    horizontal: 18,

                    vertical: 10,
                  ),

                  decoration: BoxDecoration(

                    gradient:
                        const LinearGradient(

                      colors: [

                        Color(0xFF7C3AED),

                        Color(0xFF8B5CF6),
                      ],
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      30,
                    ),
                  ),

                  child: const Text(

                    "✨ AI Premium Stylist",

                    style: TextStyle(

                      color: Colors.white,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // STATS
                Row(

                  children: [

                    Expanded(

                      child: buildStatCard(

                        title: "12",

                        subtitle:
                            "Outfits",
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(

                      child: buildStatCard(

                        title: "5",

                        subtitle:
                            "Favorites",
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // FAVORITES
                GestureDetector(

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (context) =>

                            const FavoritesScreen(),
                      ),
                    );
                  },

                  child: buildProfileTile(

                    icon: Icons.favorite,

                    title:
                        "Favorite Outfits",
                  ),
                ),

                buildProfileTile(

                  icon: Icons.settings,

                  title: "Settings",
                ),

                buildProfileTile(

                  icon: Icons.info,

                  title: "About App",
                ),

                buildProfileTile(

                  icon: Icons.support_agent,

                  title: "Support",
                ),

                const SizedBox(height: 40),

                // LOGOUT BUTTON
                SizedBox(

                  width: double.infinity,

                  height: 60,

                  child: ElevatedButton.icon(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.redAccent,

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),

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
                    ),

                    label: const Text(

                      "Logout",

                      style: TextStyle(

                        fontSize: 18,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildProfileTile({

    required IconData icon,

    required String title,

  }) {

    return Container(

      margin:
          const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(

        color:
            const Color(0xFF1E293B),

        borderRadius:
            BorderRadius.circular(18),
      ),

      child: ListTile(

        leading: Icon(

          icon,

          color: const Color(0xFF8B5CF6),
        ),

        title: Text(

          title,

          style: const TextStyle(

            color: Colors.white,

            fontWeight: FontWeight.w600,
          ),
        ),

        trailing: const Icon(

          Icons.arrow_forward_ios,

          color: Colors.white54,

          size: 18,
        ),
      ),
    );
  }

  Widget buildStatCard({

    required String title,

    required String subtitle,

  }) {

    return Container(

      padding:
          const EdgeInsets.symmetric(
        vertical: 25,
      ),

      decoration: BoxDecoration(

        color:
            const Color(0xFF1E293B),

        borderRadius:
            BorderRadius.circular(22),
      ),

      child: Column(

        children: [

          Text(

            title,

            style: const TextStyle(

              color: Colors.white,

              fontSize: 30,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(

            subtitle,

            style: const TextStyle(

              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}