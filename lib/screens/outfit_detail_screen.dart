import 'package:flutter/material.dart';

import '../utils/favorite_manager.dart';

class OutfitDetailScreen
    extends StatefulWidget {

  final Map outfit;

  const OutfitDetailScreen({

    super.key,

    required this.outfit,
  });

  @override
  State<OutfitDetailScreen> createState() =>
      _OutfitDetailScreenState();
}

class _OutfitDetailScreenState
    extends State<OutfitDetailScreen> {

  bool isFavorite = false;

  @override
  void initState() {

    super.initState();

    checkFavorite();
  }

  Future<void> checkFavorite() async {

    bool fav =
        await FavoriteManager.isFavorite(

      widget.outfit['image_path'],
    );

    setState(() {

      isFavorite = fav;
    });
  }

  Future<void> toggleFavorite() async {

    if (isFavorite) {

      await FavoriteManager.removeFavorite(

        widget.outfit['image_path'],
      );

    } else {

      await FavoriteManager.addFavorite(

        widget.outfit['image_path'],
      );
    }

    setState(() {

      isFavorite = !isFavorite;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        backgroundColor:
            isFavorite

                ? Colors.green

                : Colors.red,

        content: Text(

          isFavorite

              ? "Added To Favorites"

              : "Removed From Favorites",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFF0F172A),

      body: CustomScrollView(

        slivers: [

          // IMAGE APPBAR
          SliverAppBar(

            expandedHeight: 420,

            backgroundColor:
                const Color(0xFF0F172A),

            pinned: true,

            flexibleSpace: FlexibleSpaceBar(

              background: Hero(

                tag:
                    widget.outfit[
                        'image_path'],

                child: Image.network(

                  "http://192.168.0.166:8000/${widget.outfit['image_path']}",

                  fit: BoxFit.cover,

                  errorBuilder:
                      (
                    context,
                    error,
                    stackTrace,
                  ) {

                    return Container(

                      color:
                          Colors.black12,

                      child:
                          const Center(

                        child: Icon(

                          Icons.image,

                          color:
                              Colors.white54,

                          size: 80,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            actions: [

              IconButton(

                onPressed:
                    toggleFavorite,

                icon: AnimatedSwitcher(

                  duration:
                      const Duration(
                    milliseconds: 300,
                  ),

                  child: Icon(

                    isFavorite

                        ? Icons.favorite

                        : Icons
                            .favorite_border,

                    key: ValueKey(
                      isFavorite,
                    ),

                    color: isFavorite

                        ? Colors.red

                        : Colors.white,
                  ),
                ),
              ),
            ],
          ),

          // DETAILS
          SliverToBoxAdapter(

            child: Padding(

              padding:
                  const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // TITLE
                  Text(

                    widget.outfit[
                            'category']
                        .toString()
                        .toUpperCase(),

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 34,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Premium AI Styled Outfit",

                    style: TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // DETAILS CARD
                  Container(

                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

                    decoration: BoxDecoration(

                      color:
                          const Color(
                        0xFF1E293B,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                        25,
                      ),
                    ),

                    child: Column(

                      children: [

                        buildDetailRow(

                          icon:
                              Icons.palette,

                          title: "Color",

                          value: widget
                              .outfit['color'],
                        ),

                        const Divider(
                          color:
                              Colors.white24,
                        ),

                        buildDetailRow(

                          icon:
                              Icons.wb_sunny,

                          title: "Season",

                          value: widget
                              .outfit['season'],
                        ),

                        const Divider(
                          color:
                              Colors.white24,
                        ),

                        buildDetailRow(

                          icon:
                              Icons.event,

                          title:
                              "Occasion",

                          value: widget.outfit[
                              'occasion'],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  // AI NOTE
                  Container(

                    padding:
                        const EdgeInsets.all(
                      20,
                    ),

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
                        25,
                      ),
                    ),

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: const [

                        Text(

                          "AI Style Note",

                          style: TextStyle(

                            color:
                                Colors.white,

                            fontSize: 22,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 15),

                        Text(

                          "This outfit perfectly balances comfort and style while matching your fashion preferences.",

                          style: TextStyle(

                            color:
                                Colors.white70,

                            fontSize: 16,

                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // FAVORITE BUTTON
                  GestureDetector(

                    onTap:
                        toggleFavorite,

                    child: Container(

                      width:
                          double.infinity,

                      padding:
                          const EdgeInsets.all(
                        18,
                      ),

                      decoration:
                          BoxDecoration(

                        color:
                            isFavorite

                                ? Colors.red
                                    .withOpacity(
                                    0.15,
                                  )

                                : const Color(
                                    0xFF1E293B),

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          Icon(

                            isFavorite

                                ? Icons.favorite

                                : Icons
                                    .favorite_border,

                            color:
                                isFavorite

                                    ? Colors.red

                                    : Colors
                                        .white,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(

                            isFavorite

                                ? "Saved To Favorites"

                                : "Add To Favorites",

                            style:
                                TextStyle(

                              color:
                                  isFavorite

                                      ? Colors.red

                                      : Colors
                                          .white,

                              fontSize: 18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDetailRow({

    required IconData icon,

    required String title,

    required String value,

  }) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        vertical: 10,
      ),

      child: Row(

        children: [

          CircleAvatar(

            backgroundColor:
                Colors.deepPurple
                    .withOpacity(0.2),

            child: Icon(

              icon,

              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(width: 15),

          Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(

                title,

                style: const TextStyle(

                  color: Colors.white54,

                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 3),

              Text(

                value,

                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}