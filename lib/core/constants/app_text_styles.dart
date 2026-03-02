import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTextStyles {

  /// ========== SYSTEM STATUS ==========

  /// "Running"
  static TextStyle statusTitle = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    letterSpacing: -0.5,
    color: AppColors.white,
  );

  /// "System Status"
  static TextStyle statusLabel = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 18 / 13,
    letterSpacing: 0,
    color: AppColors.white70,
  );

  /// "Active since..."
  static TextStyle statusSubtitle = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    height: 18 / 13,
    letterSpacing: 0,
    color: AppColors.white70,
  );

  /// ========== STAT CARDS ==========

  /// "24", "98.5%"
  static TextStyle statValue = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 28 / 20,
    letterSpacing: -0.3,
    color: AppColors.white,
  );

  /// "Kuaishou IDs"
  static TextStyle statTitle = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    color: AppColors.white70,
  );

  /// "+3 this week"
  static TextStyle statSubtitle = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    color: AppColors.white60,
  );

  /// ========== SECTION TITLES ==========

  /// "Recent Activity", "Quick Actions"
  static TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 24 / 16,
    letterSpacing: -0.2,
    color: AppColors.white,
  );

  /// ========== ACTIVITY TILE ==========

  static TextStyle activityTitle = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    color: AppColors.white,
  );

  static TextStyle activitySubtitle = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    color: AppColors.white60,
  );

  /// ========== BUTTON ==========

  static TextStyle buttonText = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.2,
    color: AppColors.white,
  );

  /// ========== BOTTOM NAV ==========

  static TextStyle bottomNavActive = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 16 / 11,
    color: AppColors.primaryBlue,
  );

  static TextStyle bottomNavInactive = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 16 / 11,
    color: AppColors.white60,
  );
}