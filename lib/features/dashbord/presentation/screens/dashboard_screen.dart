import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/features/dashbord/presentation/controllers/bottom_nav_controller.dart';
import 'package:sparkle/features/dashbord/presentation/widgets/bottom_nav_bar.dart';
import 'package:sparkle/features/home/presentation/home_view.dart';
import 'package:sparkle/features/insights/presentation/insights.dart';
import 'package:sparkle/features/profile/presentation/profile.dart';
import 'package:sparkle/features/records/presentation/screens/records.dart';
import 'package:sparkle/features/reminders/presentation/screens/reminders_screen.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});
  final controller = Get.put(BottomNavController());

  final List<Widget> pages = [
    HomeView(),
    Records(),
    Reminder(),
    Insights(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: CustomBottomNavBar(),
      );
    });
  }
}
