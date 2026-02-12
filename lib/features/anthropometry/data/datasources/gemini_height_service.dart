import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';

abstract class GeminiHeightService {
  Future<String> fetchHeightData(Uint8List imageBytes);
}

class GeminiHeightServiceImpl extends GeminiHeightService {
  final GenerativeModel model;

  GeminiHeightServiceImpl(this.model);

  @override
  Future<String> fetchHeightData(Uint8List imageBytes) async {
    try {
      final prompt = TextPart(
        "Analyze this image for height measurement. "
        "Detect exactly two objects: "
        "1. 'child': The full human body from head to toe. "
        "2. 'coin': The reference coin placed on the floor. "
        "Return a JSON list. "
        "Format: [{\"label\": \"child\", \"ymin\": int, \"xmin\": int, \"ymax\": int, \"xmax\": int}, ...]. "
        "Scale 0-1000. Do not use Markdown.",
      );

      final imagePart = DataPart('image/jpeg', imageBytes);

      final response = await model.generateContent([
        Content.multi([prompt, imagePart]),
      ]);

      if (response.text == null) {
        throw Exception("API returned an empty response.");
      }

      return response.text!;
    } on GenerativeAIException catch (e) {
      throw Exception("Gemini Security/Limit Error: ${e.message}");
    } catch (e) {
      throw Exception("Network or Unknown Error: $e");
    }
  }
}
