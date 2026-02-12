// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:nusagizi/features/anthropometry/presentation/cubit/anthropometry_cubit.dart';
// import 'package:nusagizi/features/anthropometry/presentation/cubit/anthropometry_state.dart';

// class HeightMeasurementPage extends StatelessWidget {
//   final ImagePicker _picker = ImagePicker();
//   HeightMeasurementPage({super.key});

//   Future<void> _pickImage(BuildContext context) async {
//     final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
//     if (photo != null) {
//       final bytes = await photo.readAsBytes();
//       if (context.mounted) {
//         context.read<AnthropometryCubit>().measure(bytes);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Measure Child Height")),
//       body: BlocBuilder<AnthropometryCubit, AnthropometryState>(
//         builder: (context, state) {
//           if (state is AnthropometryLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is AnthropometryError) {
//             return Center(
//               child: Text(
//                 state.message,
//                 style: const TextStyle(color: Colors.red),
//               ),
//             );
//           } else if (state is AnthropometrySuccess) {
//             return Column(
//               children: [
//                 // Expanded(
//                 //   child: InteractiveViewer(
//                 //     child: Center(
//                 //       child: LayoutBuilder(
//                 //         builder: (context, constraints) {
//                 //           return AspectRatio(
//                 //             aspectRatio: state.image.width / state.image.height,
//                 //             child: CustomPaint(
//                 //               painter: HeightPainter(state.image, state.result),
//                 //             ),
//                 //           );
//                 //         },
//                 //       ),
//                 //     ),
//                 //   ),
//                 // ),
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   color: Colors.blueGrey[900],
//                   width: double.infinity,
//                   child: Column(
//                     children: [
//                       const Text(
//                         "Estimated Height",
//                         style: TextStyle(color: Colors.white70),
//                       ),
//                       Text(
//                         "${state.result.heightCm.toStringAsFixed(1)} cm",
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             );
//           }
//           return Center(
//             child: ElevatedButton.icon(
//               onPressed: () => _pickImage(context),
//               icon: const Icon(Icons.camera_alt),
//               label: const Text("Start Measurement"),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
