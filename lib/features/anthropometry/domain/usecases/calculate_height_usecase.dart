import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:nusagizi/features/anthropometry/domain/entities/height_result.dart';
import 'package:nusagizi/features/anthropometry/domain/repositories/height_repository.dart';

class CalculateHeightUsecase {
  final HeightRepository repository;

  static const double referenceSize = 2.7;
  CalculateHeightUsecase({required this.repository});

  Future<Either> call(Uint8List imageBytes) async {
    final result = await repository.getHeightData(imageBytes);

    return result.fold((error) => Left(error), (objects) {
      try {
        // 1. Find the Child
        final child = objects.firstWhere(
          (o) =>
              o.label.toLowerCase().contains('child') ||
              o.label.toLowerCase().contains('person'),
          orElse: () => throw Exception("Could not find 'child' in image."),
        );

        // 2. Find the Coin
        final coin = objects.firstWhere(
          (o) =>
              o.label.toLowerCase().contains('coin') ||
              o.label.toLowerCase().contains('reference'),
          orElse: () => throw Exception("Could not find 'coin' reference."),
        );

        // 3. Validation
        if (coin.height <= 0) {
          throw Exception("Invalid reference object height.");
        }

        // 4. Calculation
        final double ratio = child.height / coin.height;
        final double calculatedHeight = ratio * referenceSize;

        return Right(
          HeightResult(
            heightCm: calculatedHeight,
            child: child,
            reference: coin,
          ),
        );
      } catch (e) {
        return Left(e.toString().replaceAll("Exception: ", ""));
      }
    });
  }
}
