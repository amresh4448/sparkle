import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/dashbord/presentation/controllers/bottom_nav_controller.dart';
import 'package:sparkle/theme/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  CustomBottomNavBar({super.key});
  final controller = Get.find<BottomNavController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Theme(
        data: Theme.of(context).copyWith(splashFactory: NoSplash.splashFactory),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x26C8F560),
                offset: Offset(0, -4),
                blurRadius: 10,
                spreadRadius: 0,
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: controller.selectedIndex.value,
            onTap: controller.changeTab,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            backgroundColor: AppColors.grey20.withOpacity(0.5),
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: AppColors.secondryMid,

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_outlined),
                activeIcon: Icon(Icons.dashboard_rounded),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.insert_drive_file_outlined),
                activeIcon: Icon(Icons.insert_drive_file_rounded),
                label: "Records",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.alarm),
                activeIcon: Icon(Icons.alarm_on),
                label: "Reminders",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.insights_outlined),
                activeIcon: Icon(Icons.insights_rounded),
                label: 'Insights',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),

                label: "Profile",
              ),
            ],
          ),
        ),
      );
    });
  }
}
