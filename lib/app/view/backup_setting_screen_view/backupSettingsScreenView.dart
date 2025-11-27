import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:i_cloud_manager/app/customWidgets/customButtonWidget.dart';
import 'package:i_cloud_manager/app/res/app_colors/app_colors.dart';
import 'package:i_cloud_manager/app/res/app_routes/routes.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

class BackUpSettingScreenView extends StatefulWidget {
  const BackUpSettingScreenView({Key? key}) : super(key: key);

  @override
  State<BackUpSettingScreenView> createState() =>
      _BackUpSettingScreenViewState();
}

class _BackUpSettingScreenViewState extends State<BackUpSettingScreenView> {
  String? _localPath;
  String? _remotePath = "/Backup";
  bool _autoBackup = false;

  // TODO: Replace with actual folder picker later
  Future<void> _pickFolder() async {
    setState(() {
      _localPath = "/storage/emulated/0/MyFolder";
    });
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
          toolbarHeight: 100,
          backgroundColor: AppColors.backgroundblack,
          centerTitle: true,
          title: Text(
            'Backup Settings',
            style: AppTextStyles.headingStyle16(),
          ).paddingOnly(top: 50)),
      body: Container(
        width: Get.width,
        height: Get.height,
        decoration: BoxDecoration(
            color: AppColors.backgroundGrey,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // LOCAL PATH CARD
            Card(
              color: AppColors.primarcontainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Local folder',
                      style: AppTextStyles.headingStyle14light(),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            _localPath ?? 'Not selected',
                            style: AppTextStyles.subheadingStyle12light(),
                          ),
                        ),
                        TextButton(
                          onPressed: _pickFolder,
                          child: const Text('Choose'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            Card(
              color: AppColors.primarcontainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'iCloud destination',
                      style: AppTextStyles.headingStyle14light(),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            overflow: TextOverflow.ellipsis,
                            _localPath ?? 'Not selected',
                            style: AppTextStyles.subheadingStyle12light(),
                          ),
                        ),
                        TextButton(
                          onPressed: _pickFolder,
                          child: const Text('Choose'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // REMOTE PATH CARD
            const SizedBox(height: 12),

            // AUTO BACKUP SWITCH
            Card(
              color: AppColors.primarcontainer,
              child: SwitchListTile(
                activeColor: AppColors.button,
                title: Text(
                  'Enable automatic backup',
                  style: AppTextStyles.headingStyle14light(),
                ),
                subtitle: Text(
                  'Runs every 6 hours',
                  style: AppTextStyles.subheadingStyle12light(),
                ),
                value: _autoBackup,
                onChanged: (v) => setState(() => _autoBackup = v),
              ),
            ),

            const Spacer(),

            // SAVE BUTTON
            CustomButtonWidget(btnTitle: 'Save'),
          ],
        ).paddingSymmetric(horizontal: 10, vertical: 10),
      ),
    );
  }
}
