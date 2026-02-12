import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';

class FoodObjectModel extends FoodObject {
  const FoodObjectModel({
    required super.label,
    required super.ymin,
    required super.xmin,
    required super.ymax,
    required super.xmax,
  });

  factory FoodObjectModel.fromJson(Map<String, dynamic> json) {
    return FoodObjectModel(
      // Safely convert label to String, default to 'Unknown' if null
      label: json['label']?.toString() ?? 'Unknown',

      // Use the helper method for coordinates
      ymin: _parseCoordinate(json['ymin']),
      xmin: _parseCoordinate(json['xmin']),
      ymax: _parseCoordinate(json['ymax']),
      xmax: _parseCoordinate(json['xmax']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'ymin': ymin,
      'xmin': xmin,
      'ymax': ymax,
      'xmax': xmax,
    };
  }

  // Helper to handle gemini incosistent missing value
  static double _parseCoordinate(dynamic value) {
    if (value == null) return 0.0; // Handle null
    if (value is num) return value.toDouble(); // Handle int/double
    if (value is String) {
      // Handle "500" (String) -> 500.0 (double)
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  // Helper to convert a generic List<dynamic> (from jsonDecode) into a List<FoodObjectModel>
  static List<FoodObjectModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => FoodObjectModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
