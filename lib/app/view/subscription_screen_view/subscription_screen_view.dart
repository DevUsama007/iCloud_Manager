import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/widgets/planIconWidget.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/widgets/planwidget.dart';
import 'package:i_cloud_manager/app/view/subscription_screen_view/widgets/subscriptonPlantitle.dart';

class SubscriptionScreenView extends StatefulWidget {
  const SubscriptionScreenView({Key? key}) : super(key: key);

  @override
  State<SubscriptionScreenView> createState() => _SubscriptionScreenViewState();
}

class _SubscriptionScreenViewState extends State<SubscriptionScreenView> {
  bool _subscribed = false; // Whether user is premium
  int _trialDaysLeft = 7; // Example trial days
  int planNumber = 1;
  int showMore = 3;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  // Load subscription data (from API or local storage)
  Future<void> _loadStatus() async {
    await Future.delayed(const Duration(milliseconds: 300));

    // TODO: Load subscription info (e.g., from SharedPreferences or API)
    setState(() {
      _subscribed = false; // Example: not subscribed
      _trialDaysLeft = 7; // Example trial remaining
    });
  }

  // Upgrade button pressed
  Future<void> _upgrade() async {
    // TODO: Add purchase flow / API call here

    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _subscribed = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("You are now a Premium user!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundblack,
      appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: AppColors.icon,
              size: 20,
            ),
          ),
          toolbarHeight: 70,
          backgroundColor: AppColors.backgroundblack,
          centerTitle: true,
          title: Text(
            'Subscription',
            style: AppTextStyles.headingStyle16(),
          )),
      body: Container(
        decoration: BoxDecoration(
            color: AppColors.backgroundGrey,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  PlanIconWidget(),
                  Text(
                    'Free Plan',
                    style: AppTextStyles.headingStyle22(),
                  ).paddingOnly(top: 20, bottom: 10),
                  Text(
                    '10 Days Left!',
                    style: AppTextStyles.headingStyle14light(),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    'Your Free Plan Will Expire on \nDecember 22, 2025',
                    style: AppTextStyles.headingStyle14lightpro2(),
                  ).paddingSymmetric(vertical: 15),
                  PlanWidget(),
                  SizedBox(
                    height: 10,
                  ),
                  SubscriptionPlanTitleWidget(
                    '\$80/6 months (\$154/1 year)',
                    'Unlimited auto-backup',
                    planNumber == 1 ? true : false,
                    showMore == 1 ? true : false,
                    () {
                      planNumber = 1;
                      setState(() {});
                    },
                    () {
                      showMore == 1 ? showMore = 3 : showMore = 1;
                      setState(() {});
                    },
                  ),
                  SubscriptionPlanTitleWidget(
                    '\$120/6 months (\$198/1 year)',
                    'Unlimited auto-backup',
                    planNumber == 2 ? true : false,
                    showMore == 2 ? true : false,
                    () {
                      planNumber = 2;
                      setState(() {});
                    },
                    () {
                      showMore == 2 ? showMore = 3 : showMore = 2;
                      setState(() {});
                    },
                  ),
                  CustomButtonWidget(
                    btnTitle: 'Activate Plan',
                    onPress: () {
                      Get.back();
                    },
                  ).paddingOnly(top: 5)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
