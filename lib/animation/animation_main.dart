import 'package:flutter/material.dart';
import 'package:flutter_latihan/animation/home_screen.dart';
import 'package:flutter_latihan/animation/splash_screen.dart';

class AnimationHome extends StatelessWidget {
  const AnimationHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lottie Splash Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {'/': (context) => const SplashScreen(), '/home': (context) => const MyHome()},
    );
  }
}
