import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobtask/controller/auth_controller.dart';
import 'package:jobtask/utlis/app_colors.dart';
import 'package:jobtask/widgets/custom_elevated_button.dart';

import 'package:jobtask/widgets/custom_text_field.dart';

class SetPasswordScreen extends StatelessWidget {
  SetPasswordScreen({super.key});
  final AuthController controller = Get.put(AuthController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        // title: Text('profile'.tr),
        // centerTitle: true,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back_ios, color: AppColors.blackColor),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),

                Text(
                  'Set password'.tr,
                  style: GoogleFonts.roboto(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  'default password'.tr,
                  style: GoogleFonts.roboto(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 5),
                CustomTextField(
                  controller: controller.defaultPasswordController,
                  hintText: "Enter your password ".tr,
                  fillColor: AppColors.whiteColor,
                  borderColor: AppColors.greyColor,
                  // prefixIcon: const Icon(Icons.email, color: Colors.grey),
                  onChanged: (val) =>
                      controller.defaultPassword.value = val, // sync observable
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "old Password is required";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 8),
                Text(
                  'new password'.tr,
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                SizedBox(height: 5),

                /// ✅ Password Field
                CustomTextField(
                  controller: controller.newpasswordController,
                  hintText: "Enter your new password".tr,
                  fillColor: AppColors.whiteColor,
                  borderColor: AppColors.greyColor,
                  obscureText: true,
                  // prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                  // suffixIcon: const Icon(Icons.visibility, color: Colors.grey),
                  onSuffixIconTap: () {
                    print("Toggle visibility logic here");
                  },
                  onChanged: (val) =>
                      controller.password.value = val, // sync observable
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "new Password is required";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 6 characters";
                    }

                    return null;
                  },
                ),

                SizedBox(height: 8.h),
                Text(
                  'verify password'.tr,
                  style: GoogleFonts.roboto(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),

                SizedBox(height: 5.h),

                /// ✅ Password Field
                CustomTextField(
                  controller: controller.confirmpasswordController,
                  hintText: "Enter your confirm password".tr,
                  obscureText: true,
                  fillColor: AppColors.whiteColor,
                  borderColor: AppColors.greyColor,
                  // prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                  // suffixIcon: const Icon(Icons.visibility, color: Colors.grey),
                  onSuffixIconTap: () {
                    print("Toggle visibility logic here");
                  },
                  onChanged: (val) =>
                      controller.confirmpassword.value = val, // sync observable
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "confirm Password is required";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 6 characters";
                    }
                    if (value != controller.newpasswordController.text) {
                      return "password does not match";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 250.h),
                CustomButton(
                  text: "Password Changed".tr,
                  isGradient: false,
                  radius: 10.r,
                  bgColor: AppColors.darkpurple,
                  onclick: () {
                    if (_formKey.currentState!.validate()) {
                      print("✅ Password set: ${controller.password.value}");
                    }

                    print("Login button tapped!");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
