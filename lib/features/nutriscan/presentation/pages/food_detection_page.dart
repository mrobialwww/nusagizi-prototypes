import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/core/bloc/bottom_navigation_cubit.dart';

class FoodDetectionPage extends StatelessWidget {
  const FoodDetectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.rocket_launch_rounded,
                  size: 100,
                  color: Color(0xFF00C853),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Segera Hadir!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Tim kami sedang bekerja keras menyiapkan fitur spesial ini untuk Bunda dan Si Kecil.\nNantikan update selanjutnya!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.5),
              ),

              const SizedBox(height: 60),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<BottomNavCubit>(
                      context,
                    ).changeSelectedIndex(0);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C853),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Kembali ke Home",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Dont delete this one
// class FoodDetectionPage extends StatelessWidget {
//   final ImagePicker _picker = ImagePicker();
//   FoodDetectionPage({super.key});
//   Future<void> _pickAndNavigate(
//     BuildContext context,
//     ImageSource source,
//   ) async {
//     try {
//       final XFile? photo = await _picker.pickImage(source: source);
//       if (photo != null) {
//         final Uint8List bytes = await photo.readAsBytes();
//         if (context.mounted) {
//           final cubit = context.read<NutriscanCubit>();
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => BlocProvider.value(
//                 value: cubit,
//                 child: ResultFoodDetectionPage(imageBytes: bytes),
//               ),
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () => _pickAndNavigate(context, ImageSource.camera),
//               child: const Icon(Icons.camera_alt),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () => _pickAndNavigate(context, ImageSource.gallery),
//               child: const Icon(Icons.photo_library),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
