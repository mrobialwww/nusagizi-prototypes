import 'package:flutter/material.dart';
import 'package:nusagizi/core/config/assets/app_images.dart';
import 'package:nusagizi/features/anthropometry/presentation/pages/analysis_page.dart';

final List<Map<String, String>> measurementResults = [
  {"label": "TINGGI", "value": "75.5", "unit": "cm"},
  {"label": "LINGKAR KEPALA", "value": "45.0", "unit": "cm"},
  {"label": "LINGKAR LENGAN ATAS", "value": "14.0", "unit": "cm"},
];

class ValidationPage extends StatelessWidget {
  const ValidationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Konfirmasi Pengukuran",
          style: TextStyle(fontSize: 18),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            const Text(
              "Review Hasil Pemindaian",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "AI kami telah memproses data 3D-Anthropometri. Mohon verifikasi nilai-nilai ini untuk akurasi klinis guna memastikan deteksi stunting yang tepat.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 350,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 14),
                itemCount: measurementResults.length,
                itemBuilder: (context, index) {
                  final item = measurementResults[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Icon measurement
                        Image.asset(
                          AppImages.measurement,
                          width: 50,
                          height: 50,
                        ),
                        // Title & Subtitle
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['label']!,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 4),
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(color: Colors.black),
                                  children: [
                                    TextSpan(
                                      text: item['value']!,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 24,
                                      ),
                                    ),
                                    const WidgetSpan(child: SizedBox(width: 5)),
                                    TextSpan(text: item['unit']!),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        CircleAvatar(
                          backgroundColor: const Color.fromARGB(
                            255,
                            233,
                            231,
                            231,
                          ),
                          radius: 20,
                          child: Icon(Icons.edit, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 233, 231, 231),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green,
                    radius: 15,
                    child: Icon(
                      Icons.priority_high_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Kesalahan kecil dalam pengukuran dapat berdampak signifikan pada klasifikasi stunting. Pastikan anak tetap diam selama pemindaian.",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AnalysisPage()),
                ),
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                "Lanjut ke Hasil",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                foregroundColor: Colors.black,
              ),
              child: const Text(
                "Ulang Pemindaian 3D",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
