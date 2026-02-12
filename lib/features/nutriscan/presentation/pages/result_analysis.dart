import 'package:flutter/material.dart';
import 'package:nusagizi/core/config/assets/app_images.dart';

final List<Map<String, dynamic>> nutritionData = [
  {
    "title": "Protein Hewani",
    "percentage": 0.8,
    "current": "24g",
    "target": "30g",
  },
  {"title": "Zat Besi", "percentage": 0.8, "current": "24g", "target": "30g"},
  {"title": "Kalsium", "percentage": 0.8, "current": "24g", "target": "30g"},
];

final List<Map<String, dynamic>> recomendationFood = [
  {"label": "1 butir telur", "images": AppImages.telur},
  {"label": "Variasi protein hewani", "images": AppImages.hewani},
  {"label": "Susu atau olahannya", "images": AppImages.susu},
];

final List<Map<String, String>> detailNutrisiData = [
  {"label": "Energi", "value": "±420 kkal"},
  {"label": "Protein Total", "value": "±22 g"},
  {"label": "Lemak", "value": "±14 g"},
  {"label": "Karbohidrat", "value": "±55 g"},
];

class ResultAnalysis extends StatefulWidget {
  // final ui.Image image;
  final String image;
  const ResultAnalysis({super.key, required this.image});

  @override
  State<ResultAnalysis> createState() => _ResultAnalysisState();
}

class _ResultAnalysisState extends State<ResultAnalysis> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Analisis Nutrisi", style: TextStyle(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Image description
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(widget.image, width: 80, height: 80),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("BERDASARKAN FOTO MAKANAN"),
                      Text(
                        "Hari ini, 12:30 WITA",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 25),

              //Result nutrition
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      spreadRadius: 0.1,
                      blurRadius: 3,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.green,
                            radius: 15,
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 15,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Asupan Gizi Anak:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  "Cukup",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Berdasarkan standar Z-Score WHO untuk usianya.",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 233, 231, 231),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Icon(
                                Icons.straighten,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "NUSAGIZI AI: 2 potong ikan goreng terdeteksi",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Kebutuhan harian
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Kebutuhan Harian",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: nutritionData.length,
                    itemBuilder: (context, index) {
                      final item = nutritionData[index];
                      return buildNutritionProgress(
                        item['title'],
                        item['percentage'],
                        item['current'],
                        item['target'],
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Insight
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.smart_toy_rounded,
                          color: Color(0xFF2979FF),
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          "Insight dari NUSAGIZI",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Pola makan ini sudah mendukung pertumbuhan anak, namun jika variasi protein hewani tidak ditambah dalam beberapa hari ke depan, asupan zat besi bisa kurang optimal.",
                      style: TextStyle(color: Colors.black87, height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Pelajari lebih lanjut tentang pertumbuhan",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Langkah Sederhana Selanjutnya
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Langkah Sederhana Selanjutnya",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Untuk hasil lebih maksimal, Bunda bisa menambahkan:",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: recomendationFood.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final item = recomendationFood[index];

                        return Container(
                          width: 110,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black.withOpacity(0.05),
                            //     blurRadius: 10,
                            //     offset: const Offset(0, 4),
                            //   ),
                            // ],
                          ),
                          child: Column(
                            children: [
                              Image.asset(
                                item['images'],
                                height: 40,
                                width: 40,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item['label'],
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: AlignmentGeometry.center,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Lihat Rekomendasi Menu Lokal",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black, // Atau Colors.black87
                          decoration: TextDecoration.underline, // Garis bawah
                          decorationThickness: 1.5,
                        ),
                      ),
                    ),
                  ),
                  Divider(color: Colors.grey, thickness: 0.5, height: 20),
                  const SizedBox(height: 10),
                ],
              ),

              // Detail Nutrisi
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Detail Nutrisi",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_isExpanded)
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: detailNutrisiData.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = detailNutrisiData[index];

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item['label']!,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              item['value']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  const SizedBox(height: 12),
                  Text(
                    "*Sumber estimasi: Standar Pangan Indonesia & WHO",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "PEMBERITAHUAN MEDIS: ANALISIS AI INI HANYA UNTUK REFERENSI DAN TIDAK MENGGANTIKAN KONSULTASI DENGAN TENAGA MEDIS PROFESIONAL.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => {
                Navigator.of(context).popUntil((route) => route.isFirst),
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                "Simpan & Pantau Progres ",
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
                "Scan Makanan Lain",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNutritionProgress(
    String title,
    double progress,
    String current,
    String target,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              "${(progress * 100).toInt()}%",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 12,
            backgroundColor: const Color(0xFFE0E2E7),
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1A1A1A)),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Saat Ini: $current",
              style: const TextStyle(color: Colors.grey),
            ),
            Text("Target: $target", style: const TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
