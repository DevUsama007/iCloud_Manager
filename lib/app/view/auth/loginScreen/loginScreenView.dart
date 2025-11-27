import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/customWidgets/customtextfieldWidget.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/route_name.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

class LoginScreenView extends StatefulWidget {
  const LoginScreenView({super.key});

  @override
  State<LoginScreenView> createState() => _LoginScreenViewState();
}

class _LoginScreenViewState extends State<LoginScreenView> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundblack,
      body: Stack(
        children: [
          Positioned(
              top: -140,
              left: 85,
              child: Container(
                transform: Matrix4.rotationZ(0.5),
                width: Get.width * 0.8,
                height: 160,
                decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.only(bottomRight: Radius.circular(30)),
                    color: const Color.fromARGB(255, 24, 24, 24)),
              )),
          Positioned(
              top: -140,
              left: -5,
              child: Container(
                transform: Matrix4.rotationZ(0.5),
                width: Get.width * 0.8,
                height: 160,
                decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.only(bottomRight: Radius.circular(30)),
                    color: const Color.fromARGB(255, 26, 25, 25)),
              )),
          Container(
            width: Get.width,
            height: Get.height,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(AppAssets.circlepng))),
                    child: Center(
                      child: Image.asset(
                        AppAssets.cloudPng,
                      ).paddingSymmetric(horizontal: 70, vertical: 70),
                    ),
                  ).paddingOnly(top: 140),
                  Text(
                    'Welcome Back!',
                    style: AppTextStyles.headingStyle22(),
                  ),
                  Text(
                    'Login iCloud with your cradentials',
                    style: AppTextStyles.headingStyle16light(),
                  ),
                  CustomTextFieldWidget(
                          controller: emailcontroller,
                          hintText: 'enter email here')
                      .paddingSymmetric(vertical: 10),
                  CustomTextFieldWidget(
                      controller: passwordController,
                      hintText: 'enter password here',
                      obscureText: true,
                      suffixIcon: Icon(Icons.remove_red_eye)),
                  CustomButtonWidget(
                    btnTitle: 'Login',
                    onPress: () {
                      FocusScope.of(context).unfocus();
                      Get.toNamed(RouteName.otpScreenView);
                    },
                  ).paddingSymmetric(vertical: 20)
                ],
              ).paddingSymmetric(horizontal: 30),
            ),
          )
        ],
      ),
    );
  }
}
