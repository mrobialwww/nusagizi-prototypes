import 'dart:convert';
import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:nusagizi/features/anthropometry/data/datasources/gemini_height_service.dart';
import 'package:nusagizi/features/anthropometry/data/models/measurement_object_model.dart';
import 'package:nusagizi/features/anthropometry/domain/repositories/height_repository.dart';

class HeightRepositoryImpl implements HeightRepository {
  final GeminiHeightService service;

  HeightRepositoryImpl({required this.service});

  @override
  Future<Either> getHeightData(Uint8List imageBytes) async {
    try {
      final jsonString = await service.fetchHeightData(imageBytes);

      final cleanJson = jsonString
          .replaceAll("```json", "")
          .replaceAll("```", "")
          .trim();

      if (cleanJson.isEmpty) return const Left("AI returned empty data.");

      final List<dynamic> decoded = jsonDecode(cleanJson);
      final objects = MeasurementObjectModel.fromJsonList(decoded);

      return Right(objects);
    } catch (e) {
      return Left("Failed to process image: $e");
    }
  }
}
