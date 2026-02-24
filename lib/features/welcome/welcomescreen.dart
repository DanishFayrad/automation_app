import 'package:flutter/material.dart';
import 'package:jerrysmm/features/welcome/widgets/loader_selection.dart';
import 'package:jerrysmm/features/welcome/widgets/logo_selection.dart';

import 'widgets/background_layer.dart';

import 'widgets/feature_card.dart';
import 'widgets/dots_indicator.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
