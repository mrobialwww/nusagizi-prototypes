import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:nusagizi/core/bloc/bottom_navigation_cubit.dart';
import 'package:nusagizi/core/dependency_injection/service_locator.dart';
import 'package:nusagizi/core/navigation/navigation.dart';
import 'package:nusagizi/features/anthropometry/presentation/cubit/anthropometry_cubit.dart';
import 'package:nusagizi/features/nutriscan/presentation/cubit/nutriscan_cubit.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  final geminiModel = GenerativeModel(
    model: 'gemini-2.5-flash-lite',
    apiKey: dotenv.env['GEMINI_API_KEY']!,
  );
  await initializeDependencies(geminiModel);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => NutriscanCubit()),
          BlocProvider(create: (context) => AnthropometryCubit()),
          BlocProvider(create: (context) => BottomNavCubit()),
        ],
        child: NavigationWrapper(),
      ),
    );
  }
}
