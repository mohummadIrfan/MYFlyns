import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobtask/utlis/app_colors.dart';
import 'package:jobtask/view/profile/profile_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Check for user login persistence
    Timer(Duration(seconds: 3), () async {
      Get.offAll(() => ProfileScreen()); // Navigate to Home/Bottom Navigation

      // No user data, navigate to onboarding/sign-in scree
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: AppColors.darkpurple, // Set background color here
          child: Center(
            child: Text(
              'MY_FlYN'.tr,
              style: GoogleFonts.roboto(
                color: AppColors.whiteColor,
                fontSize: 40.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
