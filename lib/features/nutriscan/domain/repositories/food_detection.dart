import 'dart:typed_data';
import 'package:dartz/dartz.dart';

abstract class FoodDetectionRepository {
  Future<Either> detectFoods(Uint8List imageBytes);
}
