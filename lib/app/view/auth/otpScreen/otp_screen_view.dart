import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_assets/app_assets.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/route_name.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';
import 'package:i_cloud_manager/app/view/auth/otpScreen/widgets/otp_fields_widgets.dart';

import '../../../view_model/otp_view_model.dart';

class OtpScreenView extends StatefulWidget {
  const OtpScreenView({super.key});

  @override
  State<OtpScreenView> createState() => _OtpScreenViewState();
}

class _OtpScreenViewState extends State<OtpScreenView> {
  final OtpController controller = Get.put(OtpController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundblack,
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.all(20),
      //   child: ElevatedButton(
      //     onPressed: () {
      //       // print("OTP: ${controller.otpCode}");
      //       controller.showOtp();
      //     },
      //     child: Text("Verify OTP"),
      //   ),
      // ),
      body: Container(
        width: Get.width,
        height: Get.height,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(width: 170, height: 170, AppAssets.otppng),
                    ],
                  ).paddingOnly(bottom: 40),
                  Text(
                    'OTP Verification',
                    style: AppTextStyles.headingStyle16(),
                  ).paddingOnly(bottom: 5),
                  Text(
                    'We have sent the verifcation\ncode to your email',
                    style: AppTextStyles.headingStyle14lightpro(),
                  ).paddingOnly(bottom: 40)
                ],
              ).paddingOnly(left: 10, top: 50),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(6, (index) {
                    return otpBox(index, context, controller);
                  }),
                ),
              ),
              CustomButtonWidget(
                onPress: () {
                  // controller.showOtp();
                  Get.toNamed(RouteName.homeScreenView);
                },
                btnTitle: 'Confirm',
              ).paddingOnly(top: 40, left: 10, right: 10)
            ],
          ),
        ),
      ).paddingSymmetric(horizontal: 20, vertical: 30),
    );
  }
}
