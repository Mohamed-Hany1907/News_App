import 'package:flutter/material.dart';
import 'package:masr_news/model/category_model.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/styles.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryFragment extends StatelessWidget {
  CategoryFragment({required this.onViewAllClicked});
  Function onViewAllClicked;
  @override
  Widget build(BuildContext context) {
    var categoriesList = CategoryModel.getCategoriesList();
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.01,
        horizontal: width * 0.04,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.of(context)!.goodMorning,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          SizedBox(height: height * .02),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(height: height * .02);
              },
              itemBuilder: (context, index) {
                return Stack(
                  alignment:
                      index % 2 == 0
                          ? Alignment.bottomRight
                          : Alignment.bottomLeft,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(categoriesList[index].imagePath),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: height * .02),
                      child: ToggleSwitch(
                        customWidths: [100, 60],
                        minWidth: 90.0,
                        cornerRadius: 20.0,
                        activeBgColors: [
                          [AppColors.blackColor],
                          [AppColors.greyColor],
                        ],
                        activeFgColor: Colors.white,
                        inactiveBgColor: AppColors.greyColor,
                        inactiveFgColor: Colors.white,
                        initialLabelIndex: 1,
                        totalSwitches: 2,
                        customWidgets: [
                          Text(
                            AppLocalizations.of(context)!.viewAll,
                            style: AppStyles.bold16White,
                          ),
                          CircleAvatar(
                            backgroundColor: AppColors.blackColor,
                            radius: 20,
                            child: Icon(
                              Icons.arrow_forward_ios_outlined,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ],
                        animate: true,

                        radiusStyle: true,
                        onToggle: (index1) {
                          print('switched to: $index');
                          onViewAllClicked(categoriesList[index]);
                        },
                      ),
                    ),
                  ],
                );
              },
              itemCount: categoriesList.length,
            ),
          ),
        ],
      ),
    );
  }
}
