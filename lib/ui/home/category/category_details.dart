import 'package:flutter/material.dart';
import 'package:masr_news/model/category_model.dart';
import 'package:masr_news/ui/home/category/source_tab_widget.dart';
import 'package:masr_news/utils/app_colors.dart';

import '../../../api/api_manger.dart';
import '../../../model/SourceResponse.dart';

class CategoryDetails extends StatefulWidget {
  CategoryDetails({required this.category});
  static const String routeName = 'CategoryDetails';
  CategoryModel category;
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceResponse?>(
      future: ApiManger.getSources(widget.category.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(color: AppColors.greyColor);
        } else if (snapshot.hasError) {
          return Column(
            children: [
              const Text('Some thing went Wrong'),
              ElevatedButton(
                onPressed: () {
                  ApiManger.getSources(widget.category.id);
                  setState(() {});
                },
                child: Text('TRY AGAIN'),
              ),
            ],
          );
        }
        if (snapshot.data!.status != 'ok') {
          return Column(
            children: [
              Text(snapshot.data!.message!),
              ElevatedButton(
                onPressed: () {
                  ApiManger.getSources(widget.category.id);
                  setState(() {});
                },
                child: Text('TRY AGAIN'),
              ),
            ],
          );
        }
        //server=>data
        var sourceList = snapshot.data!.sources ?? [];
        return SourceTabWidget(sourceList: sourceList);
      },
    );
  }
}
