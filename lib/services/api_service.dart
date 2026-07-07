import 'package:dio/dio.dart';

import '../utils/user_session.dart';

class ApiService {

  // NGROK URL
 static const String baseUrl =
    "https://smart-wardrobe-backend-vedm.onrender.com";

  // DIO INSTANCE
  static final Dio dio = Dio(

    BaseOptions(

      connectTimeout:
          const Duration(seconds: 20),

      receiveTimeout:
          const Duration(seconds: 20),
    ),
  );

  // LOGIN API
  static Future login({

    required String email,
    required String password,

  }) async {

    try {

      final response = await dio.post(

        "$baseUrl/login",

        data: {

          "email": email,
          "password": password,
        },
      );

      return response.data;

    } catch (e) {

      print("LOGIN API ERROR");
      print(e);

      rethrow;
    }
  }

  // REGISTER API
  static Future register({

    required String name,
    required String email,
    required String password,

  }) async {

    try {

      final response = await dio.post(

        "$baseUrl/register",

        data: {

          "name": name,
          "email": email,
          "password": password,
        },
      );

      return response.data;

    } catch (e) {

      print("REGISTER API ERROR");
      print(e);

      rethrow;
    }
  }

  // UPLOAD OUTFIT API
  static Future uploadOutfit({

    required String imagePath,
    required String category,
    required String color,
    required String season,
    required String occasion,

  }) async {

    try {

      FormData formData = FormData.fromMap({

        "email": UserSession.userEmail,

        "category": category,
        "color": color,
        "season": season,
        "occasion": occasion,

        "image": await MultipartFile.fromFile(
          imagePath,
        ),
      });

      final response = await dio.post(

        "$baseUrl/upload-outfit",

        data: formData,
      );

      return response.data;

    } catch (e) {

      print("UPLOAD API ERROR");
      print(e);

      rethrow;
    }
  }

  // GET ALL OUTFITS
  static Future getOutfits(
      String email) async {

    try {

      final response = await dio.get(

        "$baseUrl/get-outfits/$email",
      );

      return response.data;

    } catch (e) {

      print("GET OUTFITS API ERROR");
      print(e);

      rethrow;
    }
  }

  // GET RECENT OUTFITS
  static Future getRecentOutfits(
      String email) async {

    try {

      final response = await dio.get(

        "$baseUrl/get-outfits/$email",
      );

      return response.data;

    } catch (e) {

      print("RECENT OUTFITS API ERROR");
      print(e);

      rethrow;
    }
  }

  // AI RECOMMENDATIONS
  static Future getRecommendations({

    required String email,
    required String occasion,
    required String season,

  }) async {

    try {

      final response = await dio.get(

        "$baseUrl/recommend/$email/$occasion/$season",
      );

      return response.data;

    } catch (e) {

      print("RECOMMENDATION API ERROR");
      print(e);

      rethrow;
    }
  }

  // MATCH OUTFIT
  static Future matchOutfit({

    required String email,
    required String color,

  }) async {

    try {

      final response = await dio.get(

        "$baseUrl/match-outfit/$email/$color",
      );

      return response.data;

    } catch (e) {

      print("MATCH API ERROR");
      print(e);

      rethrow;
    }
  }
}