import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jobtask/utlis/app_colors.dart';
import 'package:jobtask/utlis/app_images.dart';
import 'package:jobtask/view/my_information_screen.dart';
import 'package:jobtask/widgets/menu_item_widgets.dart';
import 'package:jobtask/widgets/my_compaign_card.dart';
//import 'package:jobtask/widgets/menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      // appBar: AppBar(
      //   title: Text('profile'.tr),
      //   centerTitle: true,
      //   backgroundColor: Colors.white,
      //   foregroundColor: Colors.black,
      //   elevation: 0,
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello,'.tr, // Replace with dynamic user name
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'John Doe'.tr, // Replace with dynamic user name
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      shape: BoxShape.circle,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Image.asset(
                            AppAssets.ic_5_camera,
                            width: 23.w,
                            height: 16.h,
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ), // spacing between image and text
                        // Text below the image
                        Text(
                          "Add Image".tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              MyCampaignsCard(),
              const SizedBox(height: 30),

              // Menu Items
              MenuItemWidget(
                title: 'My Info',
                // icon: Icons.person,
                imagePath: AppAssets.user,
                onTap: () {
                  Get.to(MyInformationScreen());
                },
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Announcements',
                // icon: Icons.campaign,
                imagePath: AppAssets.note,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Contact Us',
                // icon: Icons.chat,
                imagePath: AppAssets.messages,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'FAQ',
                //  icon: Icons.help_outline,
                imagePath: AppAssets.faq,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Terms & Policy',
                // icon: Icons.article,
                imagePath: AppAssets.note,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Log Out',
                // icon: Icons.logout,
                imagePath: AppAssets.logout,
                onTap: () {},
              ),
              Divider(color: AppColors.greyColor),
              MenuItemWidget(
                title: 'Delete Account',
                // icon: Icons.delete,
                imagePath: AppAssets.breaks,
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
