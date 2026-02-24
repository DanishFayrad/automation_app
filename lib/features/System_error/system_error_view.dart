import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
              SizedBox(height: 20),
              ErrorHeader(),
              SizedBox(height: 30),
              ErrorDetailsCard(),
              SizedBox(height: 30),
              ActionButtons(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
