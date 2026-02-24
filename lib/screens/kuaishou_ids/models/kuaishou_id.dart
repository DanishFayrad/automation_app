import 'package:flutter/material.dart';

class KuaishouId {
  final String id;
  final String status;
  final String time;
  final Color statusColor;
  final IconData statusIcon;
  final String? errorMsg;

  KuaishouId({
    required this.id,
    required this.status,
    required this.time,
    required this.statusColor,
    required this.statusIcon,
    this.errorMsg,
  });

  bool get isActive => status == 'Active';
  bool get isChecking => status == 'Checking';
  bool get isError => status == 'Error';
}