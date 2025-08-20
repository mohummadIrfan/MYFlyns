import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jobtask/utlis/app_colors.dart';

class MenuItemWidget extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final IconData? icon; // now optional
  final String? imagePath; // optional image

  const MenuItemWidget({
    super.key,
    required this.title,
    this.icon,
    this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: imagePath != null
          ? Image.asset(imagePath!, width: 24, height: 24, fit: BoxFit.cover)
          : icon != null
          ? Icon(icon, color: Colors.black87)
          : null, // nothing if both are null
      title: Text(
        title.tr,
        style: GoogleFonts.roboto(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.blacktextColor,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
