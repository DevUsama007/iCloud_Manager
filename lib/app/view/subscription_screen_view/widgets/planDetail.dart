import 'package:flutter/material.dart';
import 'package:i_cloud_manager/app/res/app_text_styles/app_text_styles.dart';

Widget planDetail() {
  return Text(
    overflow: TextOverflow.ellipsis,
    '• Premium features:\n'
    '• Unlimited auto-backup\n'
    '• Multiple folder pairs\n'
    '• Priority support',
    textAlign: TextAlign.justify,
    style: AppTextStyles.headingStyle14light(),
  );
}
