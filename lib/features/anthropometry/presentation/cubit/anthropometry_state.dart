import 'dart:ui' as ui;

import 'package:nusagizi/features/anthropometry/domain/entities/height_result.dart';

abstract class AnthropometryState {}

class AnthropometryInitial extends AnthropometryState {}

class AnthropometryLoading extends AnthropometryState {}

class AnthropometrySuccess extends AnthropometryState {
  final HeightResult result;
  final ui.Image image;
  AnthropometrySuccess(this.result, this.image);
}

class AnthropometryError extends AnthropometryState {
  final String message;
  AnthropometryError(this.message);
}
