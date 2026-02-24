import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/channel_rotation_controller.dart';
import 'widgets/rotation_status_card.dart';
import 'widgets/rotation_sequence_card.dart';
import 'widgets/rotation_settings_card.dart';
import 'widgets/add_channel_button.dart';

class ChannelRotationView extends StatelessWidget {
  ChannelRotationView({super.key});

  final controller = Get.put(ChannelRotationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1220),
        elevation: 0,
        title: const Text("Channel Rotation",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            RotationStatusCard(),
            SizedBox(height: 20),
            RotationSequenceCard(),
            SizedBox(height: 20),
            RotationSettingsCard(),
            SizedBox(height: 20),
            AddChannelButton(),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
