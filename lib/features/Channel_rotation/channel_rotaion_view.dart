import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jerrysmm/core/constants/app_colors.dart';
import 'package:jerrysmm/features/Channel_rotation/Widgets/add_channel_button.dart';
import 'package:jerrysmm/features/Channel_rotation/Widgets/advanced_settings_button.dart';

import 'Widgets/rotation_sequence_card.dart';
import 'Widgets/rotation_settings_card.dart';
import 'Widgets/rotation_status_card.dart';
import 'controller/channel_rotation_controller.dart';


class ChannelRotationView extends StatelessWidget {
  ChannelRotationView({super.key});

  final controller = Get.put(ChannelRotationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: (AppColors.scaffoldBg), // Dark background
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1220),
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Channel Rotation",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white, size: 22),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: const Color(0xFF1F2937), //  border color
            height: 1.0,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: const [
                SizedBox(height: 16),
                RotationStatusCard(),
                SizedBox(height: 24),
                RotationSequenceCard(),
                SizedBox(height: 24),
                RotationSettingsCard(),
                SizedBox(height: 30),
                AddChannelButton(onPressed: GoogleFonts.b612),
                SizedBox(height: 10),
                AdvancedSettingsButton(onPressed: GoogleFonts.gabarito)
              ],
            ),
          ),
        ),
      ),
    );
  }
}