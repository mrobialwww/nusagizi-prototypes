import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:nusagizi/features/nutriscan/data/datasources/gemini_food_service.dart';
import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';
import 'package:nusagizi/features/nutriscan/domain/repositories/food_detection.dart';

class FoodDetectionRepositoryImpl implements FoodDetectionRepository {
  final GeminiFoodService service;

  FoodDetectionRepositoryImpl({required this.service});

  @override
  Future<Either> detectFoods(Uint8List imageBytes) async {
    try {
      final jsonString = await service.fetchDetectionData(imageBytes);
      final cleanJson = jsonString
          .replaceAll("```json", "")
          .replaceAll("```", "")
          .trim();
      final List<dynamic> rawList = jsonDecode(cleanJson);

      final objects = rawList
          .map(
            (e) => FoodObject(
              label: e['label'],
              ymin: (e['ymin'] as num).toDouble(),
              xmin: (e['xmin'] as num).toDouble(),
              ymax: (e['ymax'] as num).toDouble(),
              xmax: (e['xmax'] as num).toDouble(),
            ),
          )
          .toList();

      return Right(objects);
    } catch (e) {
      debugPrint("Failed to detect objects: $e");
      return Left("Failed to detect objects: $e");
    }
  }
}
