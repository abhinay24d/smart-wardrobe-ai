import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/user_session.dart';

class MatchOutfitScreen
    extends StatefulWidget {

  const MatchOutfitScreen({
    super.key,
  });

  @override
  State<MatchOutfitScreen> createState() =>
      _MatchOutfitScreenState();
}

class _MatchOutfitScreenState
    extends State<MatchOutfitScreen> {

  String selectedColor = "";

  List matches = [];

  bool isLoading = false;

  Future<void> getMatches() async {

    setState(() {

      isLoading = true;
    });

    try {

      final response =
          await ApiService.matchOutfit(

        email: UserSession.userEmail,

        color: selectedColor,
      );

      setState(() {

        matches = List.from(

          response["matches"] ?? [],
        );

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

        centerTitle: true,

        title: const Text(

          "Complete My Outfit",

          style: TextStyle(

            color: Colors.white,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding:
                const EdgeInsets.all(20),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Text(

                  "AI Outfit Matcher",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 30,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(

                  "Find perfectly matching outfits using AI styling",

                  style: TextStyle(

                    color: Colors.white70,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 30),

                // COLOR INPUT
                TextField(

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  onChanged: (value) {

                    selectedColor = value;
                  },

                  decoration:
                      InputDecoration(

                    hintText:
                        "Enter Color",

                    hintStyle:
                        const TextStyle(

                      color:
                          Colors.white54,
                    ),

                    labelText:
                        "Select Color",

                    labelStyle:
                        const TextStyle(

                      color:
                          Colors.white70,
                    ),

                    prefixIcon:
                        const Icon(

                      Icons.palette,

                      color:
                          Color(0xFF8B5CF6),
                    ),

                    filled: true,

                    fillColor:
                        const Color(
                      0xFF1E293B,
                    ),

                    border:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),

                      borderSide:
                          BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // BUTTON
                SizedBox(

                  width:
                      double.infinity,

                  height: 60,

                  child:
                      ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      padding:
                          EdgeInsets.zero,

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),

                    onPressed:
                        isLoading

                            ? null

                            : getMatches,

                    child: Ink(

                      decoration:
                          BoxDecoration(

                        gradient:
                            const LinearGradient(

                          colors: [

                            Color(
                                0xFF7C3AED),

                            Color(
                                0xFF8B5CF6),
                          ],
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: Container(

                        alignment:
                            Alignment.center,

                        child: isLoading

                            ? const CircularProgressIndicator(
                                color:
                                    Colors
                                        .white,
                              )

                            : const Text(

                                "Find Matching Outfit",

                                style:
                                    TextStyle(

                                  fontSize:
                                      18,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                const Text(

                  "Matching Looks",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // EMPTY STATE
                if (matches.isEmpty)

                  Column(

                    children: const [

                      SizedBox(
                        height: 50,
                      ),

                      Icon(

                        Icons
                            .checkroom,

                        size: 80,

                        color:
                            Colors.white30,
                      ),

                      SizedBox(
                        height: 20,
                      ),

                      Text(

                        "No Matching Outfit Found",

                        style:
                            TextStyle(

                          color:
                              Colors.white,

                          fontSize:
                              22,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(
                        height: 10,
                      ),

                      Text(

                        "Try another color for better matches",

                        style:
                            TextStyle(

                          color:
                              Colors.white54,
                        ),
                      ),

                      SizedBox(
                        height: 80,
                      ),
                    ],
                  ),

                // MATCH LIST
                if (matches.isNotEmpty)

                  ListView.builder(

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount:
                        matches.length,

                    itemBuilder:
                        (context, index) {

                      final outfit =
                          matches[index];

                      return Container(

                        margin:
                            const EdgeInsets.only(
                          bottom: 20,
                        ),

                        decoration:
                            BoxDecoration(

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

                              color:
                                  Colors
                                      .black
                                      .withOpacity(
                                0.25,
                              ),

                              blurRadius:
                                  15,
                            ),
                          ],
                        ),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            ClipRRect(

                              borderRadius:
                                  const BorderRadius.vertical(

                                top:
                                    Radius.circular(
                                  25,
                                ),
                              ),

                              child:
                                  Image.network(

                                "http://192.168.0.166:8000/${outfit['image_path']}",

                                height:
                                    220,

                                width:
                                    double.infinity,

                                fit:
                                    BoxFit.cover,
                              ),
                            ),

                            Padding(

                              padding:
                                  const EdgeInsets.all(
                                18,
                              ),

                              child: Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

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

                                    child:
                                        Text(

                                      outfit[
                                          'category'],

                                      style:
                                          const TextStyle(

                                        color:
                                            Colors.white,

                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 15,
                                  ),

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
                                          24,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 10,
                                  ),

                                  Row(

                                    children: [

                                      const Icon(

                                        Icons
                                            .wb_sunny,

                                        color:
                                            Colors.orange,

                                        size:
                                            18,
                                      ),

                                      const SizedBox(
                                        width: 6,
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
                                    height: 6,
                                  ),

                                  Row(

                                    children: [

                                      const Icon(

                                        Icons
                                            .event,

                                        color:
                                            Colors.green,

                                        size:
                                            18,
                                      ),

                                      const SizedBox(
                                        width: 6,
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
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}