import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tickupscan/views/acccueil/home.dart';
import 'package:tickupscan/views/on_boarding.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  @override
  void initState() {
    super.initState();

    // ⏱️ Après 3 secondes, on redirige vers la page d’onboarding
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OnboardingView(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔍 Icône QR Scan
            Icon(
              Icons.qr_code_scanner,
              size: 120,
              color: Colors.black,
            ),

            const SizedBox(height: 20),

            // Nom de l'application
            const Text(
              'Tickup Scan',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Scanner vos tickets facilement',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}