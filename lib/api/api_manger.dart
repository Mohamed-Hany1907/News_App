import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:masr_news/api/api_constants.dart';
import 'package:masr_news/api/end_points.dart';
import 'package:masr_news/model/SourceResponse.dart';
import 'package:masr_news/model/newsResponse.dart';
import 'package:url_launcher/url_launcher.dart';

class ApiManger {
  // https://newsapi.org/v2/everything?q=tesla&from=2025-06-17&sortBy=publishedAt&apiKey=bea9cd54c73a4dc095cc570b67c7a051

  static Future<SourceResponse?> getSources(String categoryId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryId,
    });
    try {
      var response = await http.get(url);
      var bodyString = response.body;
      var json = jsonDecode(bodyString);
      return SourceResponse.fromJson(json);
    } catch (e) {
      throw e;
    }

    //SourceResponse.fromJson(jsonDecode(response.body));
  }

  /* https://newsapi.org/v2/everything?q=bitcoin&apiKey=bea9cd54c73a4dc095cc570b67c7a051 */
  static Future<NewsResponse?> getNewsByApi(String sourceId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,

    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }

  static Future<void> openLink(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
      throw 'Error link';
    }
  }

  static Future<NewsResponse?> searchNews({
    required String query,
    String searchIn = 'title,description,content',
    int page = 1,
    int pageSize = 20,
  }) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstants.apiKey,
      'q': query,
      'searchIn': searchIn,
      'language': 'ar',
      'sortBy': 'publishedAt',
      'page': page.toString(),
      'pageSize': pageSize.toString(),
    });

    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }
}
