import 'package:nusagizi/features/anthropometry/domain/entities/measurement_object.dart';

class MeasurementObjectModel extends MeasurementObject {
  const MeasurementObjectModel({
    required super.label,
    required super.ymin,
    required super.xmin,
    required super.ymax,
    required super.xmax,
  });

  factory MeasurementObjectModel.fromJson(Map<String, dynamic> json) {
    return MeasurementObjectModel(
      label: json['label']?.toString() ?? 'Unknown',
      ymin: _parseCoordinate(json['ymin']),
      xmin: _parseCoordinate(json['xmin']),
      ymax: _parseCoordinate(json['ymax']),
      xmax: _parseCoordinate(json['xmax']),
    );
  }

  static List<MeasurementObjectModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((e) => MeasurementObjectModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // Robust parsing to handle Null, String, or Number
  static double _parseCoordinate(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}
