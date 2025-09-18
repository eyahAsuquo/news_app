import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class NewsApi {
  final apikey = "d4036898774145149d88ef1d360c1bce";

  Future<List> fetchNews({
    required String category,
    required String country,
    required String searchquery,
    required int pageNumber,
  }) async {
    final baseUrl =
        "https://newsapi.org/v2/$searchquery?country=$country&category=$category&page=$pageNumber&apiKey=$apikey";
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final newsArticle = jsonDecode(response.body);

        return newsArticle['articles'];
      }
      return [];
    } on SocketException {
      throw Exception('RunTime Error');
    } on TimeoutException {
      throw Exception("Request Time Out");
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
