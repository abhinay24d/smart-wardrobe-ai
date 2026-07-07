import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../utils/user_session.dart';

class RecommendationScreen
    extends StatefulWidget {

  const RecommendationScreen({
    super.key,
  });

  @override
  State<RecommendationScreen> createState() =>
      _RecommendationScreenState();
}

class _RecommendationScreenState
    extends State<RecommendationScreen> {

  String selectedOccasion = "casual";

  String selectedSeason = "summer";

  List recommendations = [];

  bool isLoading = false;

  Future<void> getRecommendations() async {

    setState(() {

      isLoading = true;
    });

    try {

      final response =
          await ApiService.getRecommendations(

        email: UserSession.userEmail,

        occasion: selectedOccasion,

        season: selectedSeason,
      );

      setState(() {

        recommendations = List.from(

          response["recommendations"] ??
              [],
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

          "AI Recommendations",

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

                  "AI Fashion Stylist",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 30,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(

                  "Get smart outfit recommendations based on occasion and season",

                  style: TextStyle(

                    color: Colors.white70,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 30),

                // OCCASION
                buildDropdown(

                  title: "Occasion",

                  value:
                      selectedOccasion,

                  items: const [

                    DropdownMenuItem(

                      value: "casual",

                      child: Text(
                        "Casual",
                      ),
                    ),

                    DropdownMenuItem(

                      value: "party",

                      child: Text(
                        "Party",
                      ),
                    ),

                    DropdownMenuItem(

                      value: "formal",

                      child: Text(
                        "Formal",
                      ),
                    ),

                    DropdownMenuItem(

                      value: "gym",

                      child: Text(
                        "Gym",
                      ),
                    ),
                  ],

                  onChanged: (value) {

                    setState(() {

                      selectedOccasion =
                          value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // SEASON
                buildDropdown(

                  title: "Season",

                  value:
                      selectedSeason,

                  items: const [

                    DropdownMenuItem(

                      value: "summer",

                      child: Text(
                        "Summer",
                      ),
                    ),

                    DropdownMenuItem(

                      value: "winter",

                      child: Text(
                        "Winter",
                      ),
                    ),

                    DropdownMenuItem(

                      value: "rainy",

                      child: Text(
                        "Rainy",
                      ),
                    ),

                    DropdownMenuItem(

                      value:
                          "all season",

                      child: Text(
                        "All Season",
                      ),
                    ),
                  ],

                  onChanged: (value) {

                    setState(() {

                      selectedSeason =
                          value!;
                    });
                  },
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

                            : getRecommendations,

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

                                "Get AI Recommendations",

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

                // RESULT TITLE
                const Text(

                  "Recommended Looks",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // EMPTY STATE
                if (recommendations
                    .isEmpty)

                  Column(

                    children: const [

                      SizedBox(
                        height: 40,
                      ),

                      Icon(

                        Icons
                            .auto_awesome,

                        size: 80,

                        color:
                            Colors.white30,
                      ),

                      SizedBox(
                        height: 20,
                      ),

                      Text(

                        "No Recommendations Yet",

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

                        "Generate AI outfit suggestions",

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

                // RECOMMENDATION LIST
                if (recommendations
                    .isNotEmpty)

                  ListView.builder(

                    shrinkWrap: true,

                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount:
                        recommendations
                            .length,

                    itemBuilder:
                        (context, index) {

                      final outfit =
                          recommendations[
                              index];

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

                            // IMAGE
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
                                    260,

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

  Widget buildDropdown({

    required String title,

    required String value,

    required List<
            DropdownMenuItem<String>>
        items,

    required Function(String?)
        onChanged,

  }) {

    return DropdownButtonFormField<String>(

      value: value,

      dropdownColor:
          const Color(0xFF1E293B),

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        labelText: title,

        labelStyle: const TextStyle(
          color: Colors.white70,
        ),

        filled: true,

        fillColor:
            const Color(0xFF1E293B),

        border: OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
            20,
          ),

          borderSide: BorderSide.none,
        ),
      ),

      items: items,

      onChanged: onChanged,
    );
  }
}