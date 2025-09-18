import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:news_app/core/core.dart';
import 'package:news_app/presentation/screen_home.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 260,
              height: 260,
              child: LottieBuilder.asset(
                "assets/Animation - 1733385518568.json",
                fit: BoxFit.contain,
              ),
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Daily",
                  style: TextStyle(
                    fontSize: 35,
                    color: preyellow,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "Scope",
                  style: TextStyle(
                    fontSize: 31,
                    color: pregrey,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
      nextScreen: const ScreenHome(),
      duration: 1500,
      splashIconSize: 300,
      backgroundColor: const Color.fromARGB(255, 12, 29, 44),
      centered: true,
    );
  }
}
