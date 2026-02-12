import 'dart:typed_data';

import 'package:google_generative_ai/google_generative_ai.dart';

abstract class GeminiFoodService {
  Future<String> fetchDetectionData(Uint8List imageBytes);
}

class GeminiFoodServiceImpl extends GeminiFoodService {
  final GenerativeModel model;

  GeminiFoodServiceImpl(this.model);

  @override
  Future<String> fetchDetectionData(Uint8List imageBytes) async {
    try {
      final prompt = TextPart(
        "Return a JSON list of bounding boxes. "
        "Format: [{\"label\": \"string\", \"ymin\": int, \"xmin\": int, \"ymax\": int, \"xmax\": int}]. "
        "Scale 0-1000. Do not use Markdown.",
      );

      final imagePart = DataPart('image/jpeg', imageBytes);

      final response = await model.generateContent([
        Content.multi([prompt, imagePart]),
      ]);

      return response.text ?? "[]";
    } on GenerativeAIException catch (e) {
      throw Exception("Gemini Security/Limit Error: ${e.message}");
    } catch (e) {
      throw Exception("Network or Unknown Error: $e");
    }
  }
}
