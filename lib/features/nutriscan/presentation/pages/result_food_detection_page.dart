import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/core/config/assets/app_images.dart';
import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';
import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_cubit.dart';
import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_state.dart';
import 'package:nusagizi/features/nutriscan/presentation/pages/result_analysis.dart';

final List<FoodObject> dummyFoodObjects = [
  const FoodObject(label: "Monitor", ymin: 50, xmin: 50, ymax: 400, xmax: 450),

  const FoodObject(
    label: "Keyboard",
    ymin: 450,
    xmin: 100,
    ymax: 600,
    xmax: 900,
  ),
  const FoodObject(label: "Mouse", ymin: 500, xmin: 750, ymax: 580, xmax: 850),
  // const FoodObject(
  //   label: "Coffee Cup",
  //   ymin: 420,
  //   xmin: 600,
  //   ymax: 520,
  //   xmax: 700,
  // ),
  // const FoodObject(
  //   label: "Coffee Cup",
  //   ymin: 420,
  //   xmin: 600,
  //   ymax: 520,
  //   xmax: 700,
  // ),
  // const FoodObject(
  //   label: "Coffee Cup",
  //   ymin: 420,
  //   xmin: 600,
  //   ymax: 520,
  //   xmax: 700,
  // ),
  // const FoodObject(
  //   label: "Coffee Cup",
  //   ymin: 420,
  //   xmin: 600,
  //   ymax: 520,
  //   xmax: 700,
  // ),
  // // const FoodObject(
  //   label: "Coffee Cup",
  //   ymin: 420,
  //   xmin: 600,
  //   ymax: 520,
  //   xmax: 700,
  // ),
];

final List<String> foodImages = [
  AppImages.jagung,
  AppImages.ikan,
  AppImages.nasi,
  AppImages.sayur,
  AppImages.tempe,
];

class ResultFoodDetectionPage extends StatefulWidget {
  final Uint8List imageBytes;

  const ResultFoodDetectionPage({super.key, required this.imageBytes});

  @override
  State<ResultFoodDetectionPage> createState() =>
      _ResultFoodDetectionPageState();
}

class _ResultFoodDetectionPageState extends State<ResultFoodDetectionPage> {
  @override
  void initState() {
    super.initState();
    context.read<NutriscanCubit>().detect(widget.imageBytes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "CekPiring",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black87, Colors.transparent],
            ),
          ),
        ),
        toolbarHeight: 90,
      ),
      body: BlocBuilder<NutriscanCubit, NutriscanState>(
        builder: (context, state) {
          if (state is NutriscanLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NutriscanError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is NutriscanSuccess) {
            // } else if (state is NutriscanInitial) {
            final height = MediaQuery.of(context).size.height;
            return Stack(
              fit: StackFit.expand,
              children: [
                // 1. Top Section: Image with Boxes
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: height * 0.45,
                  child: SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          // return Image.asset(
                          //   'assets/images/food.png',
                          //   fit: BoxFit.cover,
                          // );
                          return RawImage(
                            image: state.image,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  ),
                ),

                Positioned(
                  left: 0,
                  right: 0,
                  top: height * 0.42,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: _buildObjectList(state.objects, state.image),
                    // child: _buildObjectList(dummyFoodObjects),
                  ),
                ),
              ],
            );
          }
          // Initial State
          return const Center(
            child: Text("Select an image to start detection"),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(170, 50),
                foregroundColor: Colors.black,
              ),
              child: const Text(
                "Edit",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            ElevatedButton(
              onPressed: () => {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ResultAnalysis(image: 'assets/images/food.png'),
                  ),
                ),
              },
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(170, 50),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                "Mulai Analisis",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildObjectList(List<FoodObject> objects, ui.Image image) {
    // Widget _buildObjectList(List<FoodObject> objects) {
    if (objects.isEmpty) {
      return const Center(child: Text("No objects detected."));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 30, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Cek Makanan Anak",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              "Pastikan hasil deteksi telah sesuai sebelum dianalisis.",
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Komposisi",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Column(
                    children: List.generate(objects.length, (index) {
                      final String imagePath =
                          foodImages[index % foodImages.length];
                      final obj = objects[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            Image.asset(imagePath, width: 50, height: 50),
                            const SizedBox(width: 10),
                            Text(
                              obj.label,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w100,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:nusagizi/features/nutriscan/domain/entities/food_object.dart';
// import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_cubit.dart';
// import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_state.dart';
// final List<FoodObject> dummyFoodObjects = [
//   const FoodObject(label: "Monitor", ymin: 50, xmin: 50, ymax: 400, xmax: 450),
//   const FoodObject(
//     label: "Keyboard",
//     ymin: 450,
//     xmin: 100,
//     ymax: 600,
//     xmax: 900,
//   ),
//   const FoodObject(label: "Mouse", ymin: 500, xmin: 750, ymax: 580, xmax: 850),
//   const FoodObject(
//     label: "Coffee Cup",
//     ymin: 420,
//     xmin: 600,
//     ymax: 520,
//     xmax: 700,
//   ),
//   const FoodObject(
//     label: "Coffee Cup",
//     ymin: 420,
//     xmin: 600,
//     ymax: 520,
//     xmax: 700,
//   ),
// ];
// final List<String> foodImages = [
//   'assets/images/jagung.png',
//   'assets/images/ikan.png',
//   'assets/images/nasi.png',
//   'assets/images/sayur.png',
//   'assets/images/tempe.png',
// ];
// class ResultFoodDetectionPage extends StatefulWidget {
//   final ImageSource source;
//   const ResultFoodDetectionPage({super.key, required this.source});
//   @override
//   State<ResultFoodDetectionPage> createState() =>
//       _ResultFoodDetectionPageState();
// }
// class _ResultFoodDetectionPageState extends State<ResultFoodDetectionPage> {
//   final ImagePicker _picker = ImagePicker();
//   @override
//   void initState() {
//     _pickImage(context, widget.source);
//     super.initState();
//   }
//   Future<void> _pickImage(BuildContext context, ImageSource source) async {
//     try {
//       final XFile? photo = await _picker.pickImage(source: source);
//       if (photo != null) {
//         final Uint8List bytes = await photo.readAsBytes();
//         // Trigger the Cubit
//         if (context.mounted) {
//           context.read<NutriscanCubit>().detect(bytes);
//         }
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         // ignore: use_build_context_synchronously
//         context,
//       ).showSnackBar(SnackBar(content: Text("Error picking image: $e")));
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         scrolledUnderElevation: 0,
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: Colors.black,
//           ),
//           onPressed: () {},
//         ),
//         title: const Text(
//           "NutriScan",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [Colors.black87, Colors.transparent],
//             ),
//           ),
//         ),
//         toolbarHeight: 90,
//       ),
//       body: BlocBuilder<NutriscanCubit, NutriscanState>(
//         builder: (context, state) {
//           if (state is NutriscanLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is NutriscanError) {
//             return Center(child: Text("Error: ${state.message}"));
//           } else if (state is NutriscanSuccess) {
//             // } else if (state is NutriscanInitial) {
//             return SizedBox(
//               height: MediaQuery.of(context).size.height,
//               width: double.infinity,
//               child: Stack(
//                 children: [
//                   // 1. Top Section: Image with Boxes
//                   Positioned(
//                     top: 0,
//                     left: 0,
//                     right: 0,
//                     height: MediaQuery.of(context).size.height * 0.45,
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: Center(
//                         child: LayoutBuilder(
//                           builder: (context, constraints) {
//                             // return Image.asset(
//                             //   'assets/images/food.png',
//                             //   fit: BoxFit.cover,
//                             // );
//                             return RawImage(
//                               image: state.image,
//                               fit: BoxFit.cover,
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                   // 2. Bottom Section: List of Objects
//                   Positioned(
//                     left: 0,
//                     right: 0,
//                     top: MediaQuery.of(context).size.height * 0.42,
//                     height: MediaQuery.of(context).size.height * 0.65,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: const Color.fromARGB(255, 247, 247, 247),
//                         borderRadius: BorderRadius.vertical(
//                           top: Radius.circular(20),
//                         ),
//                       ),
//                       child: _buildObjectList(state.objects),
//                       // child: _buildObjectList(dummyFoodObjects),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }
//           // Initial State
//           return const Center(
//             child: Text("Select an image to start detection"),
//           );
//         },
//       ),
//       // floatingActionButton: Column(
//       //   mainAxisAlignment: MainAxisAlignment.end,
//       //   children: [
//       //     FloatingActionButton(
//       //       heroTag: "cam",
//       //       onPressed: () => _pickImage(context, ImageSource.camera),
//       //       child: const Icon(Icons.camera_alt),
//       //     ),
//       //     const SizedBox(height: 16),
//       //     FloatingActionButton(
//       //       heroTag: "gallery",
//       //       onPressed: () => _pickImage(context, ImageSource.gallery),
//       //       child: const Icon(Icons.photo_library),
//       //     ),
//       //   ],
//       // ),
//     );
//   }
//   Widget _buildObjectList(List<FoodObject> objects) {
//     if (objects.isEmpty) {
//       return const Center(child: Text("No objects detected."));
//     }
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 30, 20, 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Cek Makanan Anak",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           SizedBox(height: 5),
//           Text(
//             "Pastikan hasil deteksi telah sesuai sebelum dianalisis.",
//             style: TextStyle(fontSize: 14, color: Colors.grey),
//           ),
//           SizedBox(height: 10),
//           Container(
//             height: 325,
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Komposisi",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 10),
//                 Expanded(
//                   child: ListView.builder(
//                     padding: EdgeInsets.zero,
//                     itemCount: objects.length,
//                     itemBuilder: (context, index) {
//                       final String imagePath =
//                           foodImages[index % foodImages.length];
//                       final obj = objects[index];
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 5),
//                         child: Row(
//                           children: [
//                             Image.asset(imagePath, width: 50, height: 50),
//                             SizedBox(width: 10),
//                             Text(
//                               obj.label,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w100,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               OutlinedButton(
//                 onPressed: () {},
//                 style: OutlinedButton.styleFrom(
//                   minimumSize: const Size(170, 50),
//                   foregroundColor: Colors.black,
//                 ),
//                 child: const Text(
//                   "Edit",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: () {},
//                 style: OutlinedButton.styleFrom(
//                   minimumSize: const Size(170, 50),
//                   backgroundColor: Colors.black,
//                   foregroundColor: Colors.white,
//                 ),
//                 child: const Text(
//                   "Mulai Analisis",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
