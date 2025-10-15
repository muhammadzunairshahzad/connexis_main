class PromotionModel {
  final String imagePath;

  PromotionModel({
    required this.imagePath,
  });

  factory PromotionModel.fromDynamicData(dynamic data) {
    return PromotionModel(
      imagePath: data['image_path'] ?? null,
    );
  }
}
