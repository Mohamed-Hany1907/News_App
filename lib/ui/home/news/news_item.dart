import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:masr_news/model/newsResponse.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/styles.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../widget/bottom_sheet_news.dart';

class NewsItem extends StatefulWidget {
  News news;

  NewsItem({required this.news});

  @override
  State<NewsItem> createState() => _NewsItemState();
}

class _NewsItemState extends State<NewsItem> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () {
        showCustomBottomSheet();
        setState(() {});
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height * 0.02,
          horizontal: width * 0.02,
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).indicatorColor, width: 2),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: widget.news.urlToImage ?? "",
                placeholder:
                    (context, url) => Center(
                      child: CircularProgressIndicator(
                        color: AppColors.greyColor,
                      ),
                    ),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height * .02),

            Text(
              widget.news.title ?? "",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            SizedBox(height: height * .02),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'By:${widget.news.author}' ?? "",
                    style: AppStyles.medium12Gray,
                  ),
                ),
                Text(
                  widget.news.publishedAt != null
                      ? timeago.format(DateTime.parse(widget.news.publishedAt!), locale: 'ar')
                      : '',
                  style: AppStyles.medium12Gray,
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  void showCustomBottomSheet() {
    showModalBottomSheet(
      context: context,

      builder: (context) => CustomBottomSheet(news: widget.news),
    );
  }
}
