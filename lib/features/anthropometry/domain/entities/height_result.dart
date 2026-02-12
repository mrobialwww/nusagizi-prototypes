import 'measurement_object.dart';

class HeightResult {
  final double heightCm;
  final MeasurementObject child;
  final MeasurementObject reference;

  HeightResult({
    required this.heightCm,
    required this.child,
    required this.reference,
  });
}
