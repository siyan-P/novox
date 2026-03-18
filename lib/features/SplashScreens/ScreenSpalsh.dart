import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:novox/features/Authentication/ui/LoginScreen.dart';

import '../../Configurations/AppConfig.dart';
import '../../Configurations/SizeConfg.dart';

class ScreenSplash extends StatefulWidget {
  const ScreenSplash({super.key});

  @override
  State<ScreenSplash> createState() => _ScreenSplashState();
}

class _ScreenSplashState extends State<ScreenSplash> {
  @override
  void initState() {
    super.initState();
    //do initial operations if required
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: Stack(
        children: [
          InkWell(
            onTap: () {
              //const BottomNavigation()
              Navigator.push(
                context,
                MaterialPageRoute(builder: ((context) => LoginScreen())),
              );
            },
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppConfig.primaryAppClr,
                    AppConfig.gradientClr1,
                    AppConfig.gradientClr,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              'Welcome to Novox\nEdtech',
              textAlign: TextAlign.center,
              style: GoogleFonts.lilitaOne(
                fontSize: 32,
                color: Colors.white,
                shadows: [
                  Shadow(
                    offset: const Offset(2.0, 4.0),
                    blurRadius: 4.0,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
