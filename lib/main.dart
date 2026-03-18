import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'Configurations/AppConfig.dart';
import 'features/SplashScreens/ScreenSpalsh.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Novox',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppConfig.primaryAppClr),
        useMaterial3: true,
        //textTheme:GoogleFonts.alefTextTheme(),
        textTheme: GoogleFonts.workSansTextTheme(),
      ),
      home: const ScreenSplash(),
    );
  }
}
