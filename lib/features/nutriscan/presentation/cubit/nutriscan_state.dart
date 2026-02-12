import 'dart:ui' as ui;

import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';

abstract class NutriscanState {}

class NutriscanInitial extends NutriscanState {}

class NutriscanLoading extends NutriscanState {}

class NutriscanSuccess extends NutriscanState {
  final List<FoodObject> objects;
  final ui.Image image;
  NutriscanSuccess(this.objects, this.image);
}

class NutriscanError extends NutriscanState {
  final String message;
  NutriscanError(this.message);
}
