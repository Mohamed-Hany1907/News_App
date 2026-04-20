import 'dart:async';
import 'package:flutter/material.dart';
import 'package:masr_news/api/api_manger.dart';
import 'package:masr_news/model/newsResponse.dart';
import 'package:masr_news/utils/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../news/news_item.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});
  static const String routName = 'Search';

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  TextEditingController searchController = TextEditingController();
  List<News> news = [];
  bool isLoading = false;
  Timer? _debounce;
  int currentPage = 1;
  bool isLastPage = false;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (!isLastPage &&
          !isLoading &&
          scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200) {
        performSearch(isLoadMore: true);
      }
    });
  }

  void performSearch({bool isLoadMore = false}) async {
    final query = searchController.text.trim();
    if (query.isEmpty) return;

    if (!isLoadMore) {
      setState(() {
        currentPage = 1;
        isLastPage = false;
        news = [];
        isLoading = true;
      });
    } else {
      setState(() {
        isLoading = true;
      });
    }

    try {
      final response =
      await ApiManger.searchNews(query: query, page: currentPage);

      final newArticles = response?.articles ?? [];

      setState(() {
        if (isLoadMore) {
          news.addAll(newArticles);
        } else {
          news = newArticles;
        }

        if (newArticles.length < 20) {
          isLastPage = true;
        } else {
          currentPage++;
        }

        isLoading = false;
      });
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    scrollController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (text) {
                if (_debounce?.isActive ?? false) _debounce!.cancel();
                _debounce = Timer(Duration(milliseconds: 600), () {
                  performSearch();
                });
              },
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: InputDecoration(

                prefixIcon: Icon(Icons.search),
                hintText: AppLocalizations.of(context)!.search_hint,




              ),
            ),

            const SizedBox(height: 16),


            if (isLoading && news.isEmpty)
              CircularProgressIndicator(color: AppColors.greyColor),

            if (!isLoading && news.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: news.length + (isLastPage ? 0 : 1),
                  itemBuilder: (context, index) {
                    if (index < news.length) {
                      return NewsItem(news: news[index]);
                    } else {
                      // Loading indicator at the bottom
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.greyColor,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),

            if (!isLoading &&
                news.isEmpty &&
                searchController.text.isNotEmpty)
              Center(child: Text(AppLocalizations.of(context)!.no_results,style: Theme.of(context).textTheme.labelLarge)),
          ],
        ),
      ),
    );
  }
}
