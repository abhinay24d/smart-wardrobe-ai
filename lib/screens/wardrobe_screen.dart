import 'package:flutter/material.dart';

import 'outfit_detail_screen.dart';

import '../utils/user_session.dart';
import '../services/api_service.dart';

class WardrobeScreen extends StatefulWidget {

  const WardrobeScreen({super.key});

  @override
  State<WardrobeScreen> createState() =>
      _WardrobeScreenState();
}

class _WardrobeScreenState
    extends State<WardrobeScreen> {

  List outfits = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    fetchOutfits();
  }

  Future<void> fetchOutfits() async {

    try {

      final response =
          await ApiService.getOutfits(

        UserSession.userEmail,
      );

      setState(() {

        outfits = response;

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

          "My Wardrobe",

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

                        Icons.checkroom,

                        size: 80,

                        color: Colors.white54,
                      ),

                      SizedBox(height: 20),

                      Text(

                        "No Outfits Found",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(

                        "Upload your first outfit",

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

                                  // CATEGORY BADGE
                                  Positioned(

                                    top: 10,

                                    left: 10,

                                    child:
                                        Container(

                                      padding:
                                          const EdgeInsets.symmetric(

                                        horizontal:
                                            12,

                                        vertical:
                                            6,
                                      ),

                                      decoration:
                                          BoxDecoration(

                                        color:
                                            Colors.deepPurple,

                                        borderRadius:
                                            BorderRadius.circular(
                                          20,
                                        ),
                                      ),

                                      child: Text(

                                        outfit[
                                            'category'],

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors.white,

                                          fontWeight:
                                              FontWeight.bold,

                                          fontSize:
                                              12,
                                        ),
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
                                            'color']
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
                                    height: 8,
                                  ),

                                  Row(

                                    children: [

                                      const Icon(

                                        Icons.wb_sunny,

                                        size: 16,

                                        color:
                                            Colors.orange,
                                      ),

                                      const SizedBox(
                                        width: 5,
                                      ),

                                      Text(

                                        outfit[
                                            'season'],

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(
                                    height: 5,
                                  ),

                                  Row(

                                    children: [

                                      const Icon(

                                        Icons.event,

                                        size: 16,

                                        color:
                                            Colors.green,
                                      ),

                                      const SizedBox(
                                        width: 5,
                                      ),

                                      Text(

                                        outfit[
                                            'occasion'],

                                        style:
                                            const TextStyle(

                                          color:
                                              Colors.white70,
                                        ),
                                      ),
                                    ],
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