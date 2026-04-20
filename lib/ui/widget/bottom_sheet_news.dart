import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:masr_news/api/api_manger.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:masr_news/utils/styles.dart';
import '../../model/newsResponse.dart';

class CustomBottomSheet extends StatefulWidget {
  CustomBottomSheet({required this.news});
  News news;
  @override
  State<CustomBottomSheet> createState() => _CustomBottomSheetState();
}

class _CustomBottomSheetState extends State<CustomBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.01,
        ),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.02,
        ),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: SingleChildScrollView(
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
                widget.news.content ?? "",
                style: AppStyles.medium14Black,
              ),
              SizedBox(height: height * .02),
              ElevatedButton(
                onPressed: () {
                  if (widget.news.url != null) {
                ApiManger.openLink(widget.news.url!);
                  }
                }
          ,
                style: ElevatedButton.styleFrom(
          
                  backgroundColor: AppColors.blackColor,
                  padding: EdgeInsets.symmetric(
                    horizontal: width * .04,
                    vertical: height * .02,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('View Full Article', style: AppStyles.medium24White),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
