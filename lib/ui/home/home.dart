import 'package:flutter/material.dart';
import 'package:masr_news/model/category_model.dart';
import 'package:masr_news/ui/home/category/category_details.dart';
import 'package:masr_news/ui/home/category/category_fragment.dart';
import 'package:masr_news/ui/home/searchTab/search_tab.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'drawer/home_drawer.dart';

class Home extends StatefulWidget {
  static const String routName = 'Home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: AppColors.blackColor,
        child: HomeDrawer(onDrawerItemClicked: onDrawerItemClicked),
      ),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.pushNamed(context, SearchTab.routName);
            },
          ),
        ],
        title: Text(
          selectedCategory?.title ?? AppLocalizations.of(context)!.home,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
      body:
          selectedCategory == null
              ? CategoryFragment(onViewAllClicked: onViewAllClicked)
              : CategoryDetails(category: selectedCategory!),
    );
  }

  CategoryModel? selectedCategory;

  void onViewAllClicked(CategoryModel newSelectedCategory) {
    selectedCategory = newSelectedCategory;
    setState(() {});
  }

  void onDrawerItemClicked() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }
}
