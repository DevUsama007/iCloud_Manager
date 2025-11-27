import 'package:flutter/material.dart';

import '../../../res/app_colors/app_colors.dart';

Widget PlanIconWidget(){
  return  Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(70),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.backgroundGrey,
                        AppColors.backgroundlighGrey.withOpacity(0.4),
                      ],
                    ),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(70),
                        color: AppColors.card),
                    child: Icon(
                      Icons.workspace_premium,
                      size: 60,
                      color: AppColors.icon,
                    ),
                  ),
                )
             ;
}