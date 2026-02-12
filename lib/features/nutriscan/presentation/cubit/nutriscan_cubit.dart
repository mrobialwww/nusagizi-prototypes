import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bloc/bloc.dart';
import 'package:nusagizi/core/dependency_injection/service_locator.dart';
import 'package:nusagizi/features/nutriscan/domain/usecases/food_detection_usecase.dart';
import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_state.dart';

class NutriscanCubit extends Cubit<NutriscanState> {
  NutriscanCubit() : super(NutriscanInitial());
  Future<void> detect(Uint8List imageBytes) async {
    emit(NutriscanLoading());

    final codec = await ui.instantiateImageCodec(imageBytes);
    final frame = await codec.getNextFrame();
    final uiImage = frame.image;

    final result = await sl<FoodDetectionUsecase>().call(imageBytes);

    result.fold(
      (error) => emit(NutriscanError(error)),
      (objects) => emit(NutriscanSuccess(objects, uiImage)),
    );
  }
}
