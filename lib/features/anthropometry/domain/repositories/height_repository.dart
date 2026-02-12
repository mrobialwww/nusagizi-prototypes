import 'dart:typed_data';

import 'package:dartz/dartz.dart';

abstract class HeightRepository {
  Future<Either> getHeightData(Uint8List imageBytes);
}
