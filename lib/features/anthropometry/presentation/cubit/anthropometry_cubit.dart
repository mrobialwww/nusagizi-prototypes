import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bloc/bloc.dart';
import 'package:nusagizi/core/dependency_injection/service_locator.dart';
import 'package:nusagizi/features/anthropometry/domain/usecases/calculate_height_usecase.dart';
import 'package:nusagizi/features/anthropometry/presentation/cubit/anthropometry_state.dart';

class AnthropometryCubit extends Cubit<AnthropometryState> {
  AnthropometryCubit() : super(AnthropometryInitial());

  Future<void> measure(Uint8List imageBytes) async {
    emit(AnthropometryLoading());

    // Decode image for UI painting
    final codec = await ui.instantiateImageCodec(imageBytes);
    final frame = await codec.getNextFrame();
    final uiImage = frame.image;

    final result = await sl<CalculateHeightUsecase>().call(imageBytes);

    result.fold(
      (error) => emit(AnthropometryError(error)),
      (data) => emit(AnthropometrySuccess(data, uiImage)),
    );
  }
}
