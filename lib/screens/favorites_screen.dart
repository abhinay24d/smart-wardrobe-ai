import 'package:flutter/material.dart';

import '../utils/favorite_manager.dart';
import '../utils/user_session.dart';

import '../services/api_service.dart';

import 'outfit_detail_screen.dart';

class FavoritesScreen
    extends StatefulWidget {

  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() =>
      _FavoritesScreenState();
}

class _FavoritesScreenState
    extends State<FavoritesScreen> {

  List outfits = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    fetchFavorites();
  }

  Future<void> fetchFavorites() async {

    try {

      // GET ALL OUTFITS
      final response =
          await ApiService.getOutfits(

        UserSession.userEmail,
      );

      // GET FAVORITE PATHS
      List<String> favorites =
          await FavoriteManager
              .getFavorites();

      // FILTER FAVORITES
      List filteredOutfits =
          response.where((outfit) {

        return favorites.contains(

          outfit['image_path'],
        );

      }).toList();

      setState(() {

        outfits = filteredOutfits;

        isLoading = false;
      });

    } catch (e) {

      print(e);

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

      appBar: AppBar(

        backgroundColor:
            const Color(0xFF0F172A),

        elevation: 0,

        title: const Text(

          "Favorite Outfits",

          style: TextStyle(

            color: Colors.white,

            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: isLoading

          ? const Center(

              child:
                  CircularProgressIndicator(),
            )

          : outfits.isEmpty

              ? Center(

                  child: Column(

                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: const [

                      Icon(

                        Icons.favorite,

                        size: 80,

                        color: Colors.redAccent,
                      ),

                      SizedBox(height: 20),

                      Text(

                        "No Favorites Yet",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(

                        "Save outfits you love",

                        style: TextStyle(

                          color: Colors.white54,

                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                )

              : GridView.builder(

                  padding:
                      const EdgeInsets.all(15),

                  itemCount: outfits.length,

                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(

                    crossAxisCount: 2,

                    crossAxisSpacing: 15,

                    mainAxisSpacing: 15,

                    childAspectRatio: 0.68,
                  ),

                  itemBuilder:
                      (context, index) {

                    final outfit =
                        outfits[index];

                    return GestureDetector(

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context) =>

                                OutfitDetailScreen(

                              outfit: outfit,
                            ),
                          ),
                        );
                      },

                      child: Container(

                        decoration: BoxDecoration(

                          color:
                              const Color(
                            0xFF1E293B,
                          ),

                          borderRadius:
                              BorderRadius.circular(
                            25,
                          ),

                          boxShadow: [

                            BoxShadow(

                              color: Colors.black
                                  .withOpacity(
                                0.25,
                              ),

                              blurRadius: 15,

                              offset:
                                  const Offset(
                                0,
                                8,
                              ),
                            ),
                          ],
                        ),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            // IMAGE
                            Expanded(

                              child: Stack(

                                children: [

                                  ClipRRect(

                                    borderRadius:
                                        const BorderRadius.vertical(

                                      top:
                                          Radius.circular(
                                        25,
                                      ),
                                    ),

                                    child: Hero(

                                      tag:
                                          outfit[
                                              'image_path'],

                                      child:
                                          Image.network(

                                        "http://192.168.0.166:8000/${outfit['image_path']}",

                                        width:
                                            double.infinity,

                                        fit:
                                            BoxFit.cover,
                                      ),
                                    ),
                                  ),

                                  Positioned(

                                    top: 10,

                                    right: 10,

                                    child: CircleAvatar(

                                      backgroundColor:
                                          Colors.white,

                                      child: const Icon(

                                        Icons.favorite,

                                        color:
                                            Colors.red,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // DETAILS
                            Padding(

                              padding:
                                  const EdgeInsets.all(
                                12,
                              ),

                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(

                                    outfit[
                                            'category']
                                        .toString()
                                        .toUpperCase(),

                                    style:
                                        const TextStyle(

                                      color:
                                          Colors.white,

                                      fontSize:
                                          18,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 5,
                                  ),

                                  Text(

                                    outfit[
                                        'color'],

                                    style:
                                        const TextStyle(

                                      color:
                                          Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}