import 'package:flutter/material.dart';
import 'package:masr_news/ui/home/drawer/drawer_item.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/assets_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:masr_news/utils/styles.dart';
import 'package:provider/provider.dart';
import '../../../provider/app_language_provider.dart';
import '../../../provider/app_theme_provider.dart';
import '../../languge_bottom_sheet.dart';
import '../../theme_bottom_sheet.dart';

class HomeDrawer extends StatefulWidget {
  HomeDrawer({required this.onDrawerItemClicked});
  Function onDrawerItemClicked;

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var LanguageProvider = Provider.of<AppLanguageProvider>(context);
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          color: AppColors.whiteColor,
          width: double.infinity,
          height: height * .20,
          child: Text(
            AppLocalizations.of(context)!.newsApp,
            style: AppStyles.bold24Black,
          ),
        ),
        InkWell(
          onTap: () {
            widget.onDrawerItemClicked();
            setState(() {});
          },
          child: DrawerItem(
            imagePath: AssetsManger.iconHome,
            text: AppLocalizations.of(context)!.goToHome,
          ),
        ),
        Divider(
          endIndent: width * .06,
          indent: width * .06,
          color: AppColors.whiteColor,
          thickness: 2,
        ),
        DrawerItem(
          imagePath: AssetsManger.iconTheme,
          text: AppLocalizations.of(context)!.theme,
        ),
        InkWell(
          onTap: () {
            showThemeBottomSheet();
          },
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * .02,
              vertical: height * .01,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * .04,

              vertical: height * .01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.whiteColor, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  themeProvider.AppTheme == ThemeMode.dark
                      ? AppLocalizations.of(context)!.dark
                      : AppLocalizations.of(context)!.light,
                  style: AppStyles.medium20White,
                ),
                Icon(
                  Icons.arrow_drop_down,
                  size: 30,
                  color: AppColors.whiteColor,
                ),
              ],
            ),
          ),
        ),
        Divider(
          endIndent: width * .06,
          indent: width * .06,
          color: AppColors.whiteColor,
          thickness: 2,
        ),
        DrawerItem(
          imagePath: AssetsManger.iconLanguage,
          text: AppLocalizations.of(context)!.language,
        ),
        InkWell(
          onTap: () {
            showLangugeBottomSheet();
          },
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * .04,

              vertical: height * .01,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * .04,

              vertical: height * .01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.whiteColor, width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LanguageProvider.appLanguage == 'en'
                      ? AppLocalizations.of(context)!.english
                      : AppLocalizations.of(context)!.arabic,
                  style: AppStyles.medium20White,
                ),
                Icon(
                  Icons.arrow_drop_down,
                  size: 30,
                  color: AppColors.whiteColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void showLangugeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => langugeBottomSheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => themeBottomSheet(),
    );
  }
}
