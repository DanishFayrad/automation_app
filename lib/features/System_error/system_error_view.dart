import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jerrysmm/features/System_error/Widgets/Metadatacard.dart';
import 'package:jerrysmm/features/System_error/Widgets/action_buttons.dart';
import 'package:jerrysmm/features/System_error/Widgets/error_details_card.dart';
import 'package:jerrysmm/features/System_error/Widgets/error_header.dart';
import 'controller/system_error_controller.dart';


class SystemErrorView extends StatelessWidget {
  SystemErrorView({super.key});

  final controller = Get.put(SystemErrorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: const [
              // inside Column children:
              const ErrorHeader(),
              const SizedBox(height: 30),
              const ErrorDetailsCard(),
              const SizedBox(height: 16), // Adjusted spacing
              MetadataCard(), // Added this
              const SizedBox(height: 30),
              const ActionButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
