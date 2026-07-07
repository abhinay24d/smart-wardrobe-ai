import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/api_service.dart';

class UploadScreen extends StatefulWidget {

  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() =>
      _UploadScreenState();
}

class _UploadScreenState
    extends State<UploadScreen> {

  File? image;

  bool isUploading = false;

  final categoryController =
      TextEditingController();

  final colorController =
      TextEditingController();

  final seasonController =
      TextEditingController();

  final occasionController =
      TextEditingController();

  Future<void> pickImage() async {

    final pickedImage =
        await ImagePicker().pickImage(

      source: ImageSource.gallery,
    );

    if (pickedImage != null) {

      setState(() {

        image = File(pickedImage.path);
      });
    }
  }

  Future<void> uploadOutfit() async {

    if (image == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content:
              Text("Please select image"),
        ),
      );

      return;
    }

    setState(() {

      isUploading = true;
    });

    try {

      final response =
          await ApiService.uploadOutfit(

        imagePath: image!.path,

        category:
            categoryController.text,

        color: colorController.text,

        season:
            seasonController.text,

        occasion:
            occasionController.text,
      );

      print(response);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          backgroundColor:
              Colors.green,

          content: Text(

            "Outfit Uploaded Successfully",
          ),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      print(e);

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          backgroundColor:
              Colors.red,

          content:
              Text("Upload Failed"),
        ),
      );

    } finally {

      setState(() {

        isUploading = false;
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

          "Upload Outfit",

          style: TextStyle(

            color: Colors.white,

            fontWeight:
                FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            const Text(

              "Create New Outfit",

              style: TextStyle(

                color: Colors.white,

                fontSize: 30,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(

              "Upload your fashion style with AI",

              style: TextStyle(

                color: Colors.white70,

                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            // IMAGE PICKER
            GestureDetector(

              onTap: pickImage,

              child: Container(

                height: 280,

                width: double.infinity,

                decoration: BoxDecoration(

                  color:
                      const Color(
                    0xFF1E293B,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    30,
                  ),

                  border: Border.all(

                    color:
                        Colors.white12,
                  ),
                ),

                child: image == null

                    ? Column(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: const [

                          Icon(

                            Icons
                                .add_photo_alternate,

                            color:
                                Colors.white70,

                            size: 70,
                          ),

                          SizedBox(
                            height: 15,
                          ),

                          Text(

                            "Tap to Select Image",

                            style: TextStyle(

                              color:
                                  Colors.white,

                              fontSize:
                                  18,

                              fontWeight:
                                  FontWeight
                                      .w600,
                            ),
                          ),

                          SizedBox(
                            height: 8,
                          ),

                          Text(

                            "Upload stylish fashion outfit",

                            style: TextStyle(

                              color: Colors
                                  .white54,
                            ),
                          ),
                        ],
                      )

                    : ClipRRect(

                        borderRadius:
                            BorderRadius.circular(
                          30,
                        ),

                        child: Image.file(

                          image!,

                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 30),

            buildTextField(

              controller:
                  categoryController,

              hint: "Category",

              icon:
                  Icons.checkroom,
            ),

            const SizedBox(height: 20),

            buildTextField(

              controller:
                  colorController,

              hint: "Color",

              icon: Icons.palette,
            ),

            const SizedBox(height: 20),

            buildTextField(

              controller:
                  seasonController,

              hint: "Season",

              icon:
                  Icons.wb_sunny,
            ),

            const SizedBox(height: 20),

            buildTextField(

              controller:
                  occasionController,

              hint: "Occasion",

              icon: Icons.event,
            ),

            const SizedBox(height: 35),

            // UPLOAD BUTTON
            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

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
                    isUploading

                        ? null

                        : uploadOutfit,

                child: Ink(

                  decoration:
                      BoxDecoration(

                    gradient:
                        const LinearGradient(

                      colors: [

                        Color(0xFF7C3AED),

                        Color(0xFF8B5CF6),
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

                    child: isUploading

                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )

                        : const Text(

                            "Upload Outfit",

                            style: TextStyle(

                              fontSize: 20,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget buildTextField({

    required TextEditingController
        controller,

    required String hint,

    required IconData icon,

  }) {

    return TextField(

      controller: controller,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white54,
        ),

        prefixIcon: Icon(

          icon,

          color:
              const Color(0xFF8B5CF6),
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
    );
  }
}