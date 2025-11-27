import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/autoBackTileWidget.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/autoBackupFolderWidget.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/custom_app_bar.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/gridViewContainer.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/listTilewidget.dart';
import 'package:i_cloud_manager/app/view/home_screen_view/widgets/uploadFileWidget.dart';
import 'package:i_cloud_manager/app/view_model/homepage_view_model.dart';

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  List<String> foldersName = ['photos', 'document', 'videos', 'office'];
  bool isGrid = true;
  HomepageViewModel homepageController = Get.put(HomepageViewModel());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundblack,
      body: GestureDetector(
        onPanUpdate: (details) {
          homepageController.updateBtnPossition(
              details.delta.dx, details.delta.dy);
        },
        child: Stack(
          children: [
            Container(
                width: Get.width,
                height: Get.height,
                child: Column(
                  children: [
                    CustomAppBar(),
                    SizedBox(
                      height: 20,
                    ),
                    Expanded(
                      child: Container(
                        width: Get.width,
                        // height: Get.height * 0.780,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(40),
                                topRight: Radius.circular(40)),
                            color: AppColors.backgroundGrey),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 20,
                              ),
                              AutoBackupTileWidget(),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: List.generate(
                                    foldersName.length,
                                    (index) {
                                      return AutoBackupFolderWidget(
                                          () {}, foldersName[index]);
                                    },
                                  ),
                                ),
                              ),
                              Divider(
                                color: AppColors.divider,
                              ).paddingSymmetric(vertical: 5),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'iCloud Drive',
                                    style: AppTextStyles.headingStyle16light(),
                                  ),
                                  !isGrid
                                      ? InkWell(
                                          onTap: () {
                                            isGrid = !isGrid;
                                            setState(() {});
                                          },
                                          child: Row(
                                            children: [
                                              Text(
                                                'Grid',
                                                style: AppTextStyles.customText(
                                                    color: AppColors
                                                        .secondaryText
                                                        .withOpacity(0.6)),
                                              ),
                                              SizedBox(
                                                width: 3,
                                              ),
                                              Icon(
                                                Icons.grid_on,
                                                size: 20,
                                                color: AppColors.icon
                                                    .withOpacity(0.5),
                                              ),
                                            ],
                                          ),
                                        )
                                      : InkWell(
                                          onTap: () {
                                            isGrid = !isGrid;
                                            setState(() {});
                                          },
                                          child: Row(
                                            children: [
                                              Text(
                                                'List',
                                                style: AppTextStyles.customText(
                                                    color: AppColors
                                                        .secondaryText
                                                        .withOpacity(0.6)),
                                              ),
                                              SizedBox(
                                                width: 3,
                                              ),
                                              Icon(
                                                Icons.list,
                                                size: 20,
                                                color: AppColors.icon
                                                    .withOpacity(0.5),
                                              ),
                                            ],
                                          ),
                                        )
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),

                              AnimatedSwitcher(
                                switchInCurve: Curves.linear,
                                switchOutCurve: Curves.linear,
                                // reverseDuration: Duration(seconds: 5),
                                duration: Duration(milliseconds: 500),
                                transitionBuilder: (Widget child,
                                    Animation<double> animation) {
                                  // You can use different animations here (fade, scale, slide)
                                  return FadeTransition(
                                      child: child,
                                      opacity: animation
                                          .drive(Tween(begin: 0.3, end: 1)));
                                },
                                child: isGrid
                                    ? Wrap(
                                        key: ValueKey(1),
                                        children: List.generate(
                                          6,
                                          (index) {
                                            return GridViewContainer()
                                                .paddingSymmetric(
                                                    horizontal: 5, vertical: 5);
                                          },
                                        ),
                                      )
                                    : Column(
                                        key: ValueKey(2),
                                        children: List.generate(
                                          6,
                                          (index) {
                                            return ListTileWidget();
                                          },
                                        ),
                                      ),
                              ),
                              // isGrid
                              //     ? Wrap(
                              //         children: List.generate(
                              //           6,
                              //           (index) {
                              //             return GridViewContainer().paddingSymmetric(
                              //                 horizontal: 5, vertical: 5);
                              //           },
                              //         ),
                              //       )
                              //     : Column(
                              //         children: List.generate(
                              //           6,
                              //           (index) {
                              //             return ListTileWidget();
                              //           },
                              //         ),
                              //       ),
                              SizedBox(
                                height: 20,
                              )
                            ],
                          ).marginSymmetric(horizontal: 20),
                        ),
                      ),
                    )
                  ],
                )),
            Obx(
              () {
                return Positioned(
                    bottom: homepageController.uploadBtnx.value,
                    right: homepageController.uploadBtny.value,
                    child: UploadFileWidget(
                      () {
                        Get.showSnackbar(GetSnackBar(
                          title: 'Add New',
                          message: 'Service Not Available',
                        ));
                      },
                    ));
              },
            )
          ],
        ),
      ),
    );
  }
}
