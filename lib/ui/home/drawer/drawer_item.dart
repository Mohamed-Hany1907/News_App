import 'package:flutter/material.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/styles.dart';

class DrawerItem extends StatelessWidget {
  String imagePath;
  String text;
  DrawerItem({required this.imagePath, required this.text});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * .01,
        horizontal: width * .02,
      ),
      child: Row(
        children: [
          ImageIcon(AssetImage(imagePath), color: AppColors.whiteColor),
          SizedBox(width: width * .01),
          Text(text, style: AppStyles.bold20White),
        ],
      ),
    );
  }
}
