import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:masr_news/api/api_manger.dart';
import 'package:masr_news/model/SourceResponse.dart';
import 'package:masr_news/model/newsResponse.dart';
import 'package:masr_news/ui/home/news/news_item.dart';
import 'package:masr_news/utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
  Source source;
  NewsWidget({required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse?>(
      future: ApiManger.getNewsByApi(widget.source.id ?? ""),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.greyColor),
          );
        } else if (snapshot.hasError) {
          return Column(
            children: [
              const Text('Some thing went wrong'),
              ElevatedButton(
                onPressed: () {
                  ApiManger.getNewsByApi(widget.source.id ?? "");
                  setState(() {});
                },
                child: Text('Try Again'),
              ),
            ],
          );
        }
        if (snapshot.data!.status != 'ok') {
          return Center(
            child: Column(
              children: [
                Text(snapshot.data!.message!),
                ElevatedButton(
                  onPressed: () {
                    ApiManger.getNewsByApi(widget.source.id ?? "");
                    setState(() {});
                  },
                  child: Text('Try Again'),
                ),
              ],
            ),
          );
        }
        var newsList = snapshot.data!.articles!;
        return ListView.builder(
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
          itemCount: newsList.length,
        );
      },
    );
  }
}
