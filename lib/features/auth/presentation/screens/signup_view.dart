import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/utils/validations.dart';
import 'package:sparkle/features/auth/presentation/controllers/auth_ctrl.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_input_box.dart';
import 'package:sparkle/widgets/app_outlined_button.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';
import 'package:sparkle/widgets/shrink_button.dart';

class SignupView extends GetView<AuthController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      isLbackBtn: true,
      appBarBottom: PreferredSize(
        preferredSize: const Size.fromHeight(20),
        child: SizedBox.shrink(),
      ),

      title: "Create Account",
      subtitle: Text(
        "Set up your Health profile",
        style: AppTextStyles.bodyBold2.copyWith(color: AppColors.meldWhite),
      ),

      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 0),
            child: Form(
              child: Center(
                child: ListView(
                  physics: BouncingScrollPhysics(),
                  children: [
                    SizedBox(height: 50),
                    AppInputBox(
                      controller: controller.fullNameController,
                      placeHolder: 'Full Name',
                      hintText: 'amresh kumar',
                      validator: (value) => Validations.name(value),
                    ),
                    SizedBox(height: 18),

                    AppInputBox(
                      controller: controller.emailController,
                      placeHolder: 'Email',
                      hintText: 'akumar@gmail.com',
                      validator: Validations.validateEmail,
                    ),
                    SizedBox(height: 18),
                    AppInputBox(
                      controller: controller.passwordController,
                      placeHolder: 'Password',
                      hintText: 'minimum 6 characters',
                      validator: Validations.validatePassword,
                    ),
                    SizedBox(height: 18),

                    AppInputBox(
                      onTap: () {
                        controller.selectDate(context);
                      },
                      controller: controller.dateOfBirthController,
                      placeHolder: 'Date of Birth',
                      hintText: 'mm/dd/yyyy',
                      // validator: (value) => Validations.dob(value),
                    ),
                    SizedBox(height: 18),
                    AppInputBox(
                      controller: controller.bloodGroupController,
                      placeHolder: 'Blood Group',
                      hintText: 'e.g., B+',
                      // validator: (value) => Validations.dob(value),
                    ),
                    SizedBox(height: 18),
                    AppInputBox(
                      controller: controller.allergiesController,
                      placeHolder: 'Allergies',
                      hintText: 'e.g., Peanuts, Pollen',
                      // validator: (value) => Validations.dob(value),
                    ),
                    SizedBox(height: 36),

                    AppOutlinedButton(
                      width: Get.width,
                      textStyle: AppTextStyles.bodyBold1.copyWith(
                        color: AppColors.white,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      onPressed: () {
                        controller.createAccount();
                      },
                      text: 'Create account',
                      isSelection: true,
                    ),

                    SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "By continuing you agree to our ",
                          style: AppTextStyles.bodyBold2.copyWith(
                            color: AppColors.succesGreen,
                          ),
                        ),
                        SizedBox(width: 3),
                        ShrinkButton(
                          onPressed: () async {},
                          child: Text(
                            "Privacy Policy",
                            style: AppTextStyles.bodyBold2.copyWith(
                              color: AppColors.primary1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Obx(() => CPI(isLoading: controller.isLoading.value)),
        ],
      ),
    );
  }
}
