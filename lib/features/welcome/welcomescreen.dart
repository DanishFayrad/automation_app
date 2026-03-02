import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jerrysmm/features/Dashboard/automation_dashboard.dart';
import 'package:jerrysmm/features/welcome/widgets/loader_selection.dart';
import 'package:jerrysmm/features/welcome/widgets/logo_selection.dart';
import 'widgets/background_layer.dart';
import 'widgets/feature_card.dart';
import 'widgets/dots_indicator.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AutomationDashboard(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          BackgroundLayer(),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 20),
                Column(
                  children: [
                    LogoSection(),
                    SizedBox(height: 30),
                    FeatureCard(),
                    SizedBox(height: 25),
                    DotsIndicator(totalDots: 3, currentIndex: 1),
                  ],
                ),
                LoaderSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}