import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/shrink_button.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.title,
    this.subtitle,
    this.actions,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.appBarBottom,
    this.isLbackBtn = false,
    this.appBarSpace = 8.0,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final String? title;
  final Widget? subtitle;
  final List<Widget>? actions;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool isLbackBtn;
  final double appBarSpace;
  final PreferredSizeWidget? appBarBottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: backgroundColor ?? Colors.white,
      appBar: appBar ?? _buildDefaultAppBar(),
      body: body,
      bottomNavigationBar: bottomNavigationBar,
    );
  }

  PreferredSizeWidget? _buildDefaultAppBar() {
    if (title == null) return null;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: isLbackBtn
          ? Padding(
              padding: EdgeInsets.only(top: appBarSpace),
              child: ShrinkButton(
                onPressed: () => Get.back(),
                child: Icon(Icons.arrow_back_ios, color: AppColors.baseGrey),
              ),
            )
          : null,
      title:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: appBarSpace),
            Text(
              title!,
              style: AppTextStyles.bodyBold1.copyWith(color: AppColors.white),
            ),
            if (subtitle != null)
              subtitle!
          ],
        
      ),
      actions: actions,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          width: double.infinity,
          color: AppColors.succesGreen,
        ),
      ),
      bottom: appBarBottom,
      forceMaterialTransparency: false,
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? appBarWidget;
  final List<Widget>? actions;
  const CustomAppBar({super.key, required this.appBarWidget, this.actions});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: appBarWidget,
      actions: actions,
    );
  }
}
