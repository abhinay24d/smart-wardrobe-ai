class OutfitModel {

  final String imagePath;

  OutfitModel({
    required this.imagePath,
  });

  factory OutfitModel.fromJson(
      Map<String, dynamic> json) {

    return OutfitModel(

      imagePath: json['image_path'],
    );
  }
}