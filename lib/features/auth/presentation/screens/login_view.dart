import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sparkle/core/utils/validations.dart';
import 'package:sparkle/features/auth/presentation/controllers/auth_ctrl.dart';
import 'package:sparkle/routes/app_routes.dart';
import 'package:sparkle/theme/app_colors.dart';
import 'package:sparkle/theme/text_style.dart';
import 'package:sparkle/widgets/app_input_box.dart';
import 'package:sparkle/widgets/app_outlined_button.dart';
import 'package:sparkle/widgets/app_scaffold.dart';
import 'package:sparkle/widgets/cpi.dart';
import 'package:sparkle/widgets/shrink_button.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 0),
              child: SingleChildScrollView(
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: AppColors.primary2.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Icon(
                          Icons.access_time,
                          color: AppColors.primary2,
                          size: 35,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Sparkle",
                        style: AppTextStyles.heading1.copyWith(
                          color: AppColors.secondryGrey,
                        ),
                      ),
                      Text(
                        "Let’s login to your account",
                        style: AppTextStyles.bodyBold2.copyWith(
                          color: AppColors.secondryBlack,
                        ),
                      ),
                      SizedBox(height: 32),
                      AppInputBox(
                        controller: controller.loginEmailController,
                        placeHolder: 'Email',
                        hintText: 'akumar@gmail.com',
                        validator: Validations.validateEmail,
                      ),
                      SizedBox(height: 18),
                      AppInputBox(
                        controller: controller.loginPasswordController,
                        placeHolder: 'Password',
                        hintText: 'Enter Password',
                        validator: Validations.validatePassword,
                      ),
                      SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ShrinkButton(
                          onPressed: () async {},
                          child: Text(
                            "Forgot password?",
                            style: AppTextStyles.bodyBold2.copyWith(
                              color: AppColors.primary2,
                            ),
                          ),
                        ),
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

                           controller.login();
                        },
                        text: 'Sign in',
                        isSelection: true,
                      ),

                      SizedBox(height: 32),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: AppTextStyles.bodyBold2.copyWith(
                              color: AppColors.succesGreen,
                            ),
                          ),
                          SizedBox(width: 3),
                          ShrinkButton(
                            onPressed: () async {
                              Get.toNamed(Routes.signup);
                            },
                            child: Text(
                              "Sign up",
                              style: AppTextStyles.bodyBold1.copyWith(
                                color: AppColors.primary1,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 58),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: AppTextStyles.heptaSlab.copyWith(
                            color: AppColors.secondryMid,
                          ),
                          children: [
                            TextSpan(text: "By signing in, you agree to the "),

                            TextSpan(
                              text: "Terms of Service",
                              style: AppTextStyles.heptaSlab.copyWith(
                                color: AppColors.primary1,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  if (kDebugMode) {
                                    print("Terms of Service tapped");
                                  }
                                },
                            ),

                            TextSpan(text: " and "),

                            TextSpan(
                              text: "Privacy Policy",
                              style: AppTextStyles.heptaSlab.copyWith(
                                color: AppColors.primary1,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w600,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  if (kDebugMode) {
                                    print("Privacy Policy tapped!");
                                  }
                                },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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
