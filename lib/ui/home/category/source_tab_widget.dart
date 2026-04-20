import 'package:flutter/material.dart';
import 'package:masr_news/model/SourceResponse.dart';
import 'package:masr_news/ui/home/category/source_name_widget.dart';
import 'package:masr_news/ui/home/news/news_widget.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/styles.dart';

class SourceTabWidget extends StatefulWidget {
  SourceTabWidget({required this.sourceList});
  List<Source> sourceList;

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourceList.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).indicatorColor,
            dividerColor: AppColors.transparentColor,
            tabs:
                widget.sourceList.map((source) {
                  return SourceNameWidget(
                    source: source,
                    isSelected:
                        selectedIndex == widget.sourceList.indexOf(source),
                  );
                }).toList(),
          ),
          Expanded(child: NewsWidget(source: widget.sourceList[selectedIndex])),
        ],
      ),
    );
  }
}
