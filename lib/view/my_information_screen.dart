import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobtask/utlis/app_colors.dart';
import 'package:jobtask/utlis/app_images.dart';
import 'package:jobtask/view/profile/set_password_screen.dart';
import 'package:jobtask/widgets/menu_item_widgets.dart';
//import 'package:jobtask/widgets/menu_item.dart';

class MyInformationScreen extends StatelessWidget {
  const MyInformationScreen({super.key});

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),

              Text(
                'My Information'.tr,
                style: GoogleFonts.roboto(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              const SizedBox(height: 30),

              // Menu Items
              MenuItemWidget(
                title: 'My Information',
                // icon: Icons.person,
                // imagePath: AppAssets.user,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Password Settings',
                // icon: Icons.campaign,
                //imagePath: AppAssets.note,
                onTap: () {
                  Get.to(SetPasswordScreen());
                },
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Favorite Categories',
                // icon: Icons.chat,
                // imagePath: AppAssets.messages,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
            ],
          ),
        ),
      ),
    );
  }
}
