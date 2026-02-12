import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:nusagizi/features/nutriscan/domain/repositories/food_detection.dart';

class FoodDetectionUsecase {
  final FoodDetectionRepository repository;

  FoodDetectionUsecase({required this.repository});

  Future<Either> call(Uint8List imageBytes) async {
    return await repository.detectFoods(imageBytes);
  }
}
