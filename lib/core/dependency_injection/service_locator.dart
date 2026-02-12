import 'package:get_it/get_it.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:nusagizi/features/anthropometry/data/datasources/gemini_height_service.dart';
import 'package:nusagizi/features/anthropometry/data/repositories/height_repository_impl.dart';
import 'package:nusagizi/features/anthropometry/domain/repositories/height_repository.dart';
import 'package:nusagizi/features/anthropometry/domain/usecases/calculate_height_usecase.dart';
import 'package:nusagizi/features/nutriscan/data/datasources/gemini_food_service.dart';
import 'package:nusagizi/features/nutriscan/data/repositories/food_detection_repository_impl.dart';
import 'package:nusagizi/features/nutriscan/domain/repositories/food_detection.dart';
import 'package:nusagizi/features/nutriscan/domain/usecases/food_detection_usecase.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies(GenerativeModel model) async {
  //services/datasources
  sl.registerSingleton<GeminiFoodService>(GeminiFoodServiceImpl(model));
  sl.registerSingleton<GeminiHeightService>(GeminiHeightServiceImpl(model));

  //repositories
  sl.registerLazySingleton<FoodDetectionRepository>(
    () => FoodDetectionRepositoryImpl(service: sl<GeminiFoodService>()),
  );
  sl.registerLazySingleton<HeightRepository>(
    () => HeightRepositoryImpl(service: sl<GeminiHeightService>()),
  );

  //usecases
  sl.registerSingleton<FoodDetectionUsecase>(
    FoodDetectionUsecase(repository: sl<FoodDetectionRepository>()),
  );
  sl.registerSingleton<CalculateHeightUsecase>(
    CalculateHeightUsecase(repository: sl<HeightRepository>()),
  );
}
