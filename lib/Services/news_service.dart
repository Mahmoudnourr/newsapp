import 'package:dio/dio.dart';
import 'package:newsapp/Models/NewsCard.dart';

class NewsService {
  final Dio dio;
  String category;
  
  NewsService({required this.dio, this.category = "general"});

  Future<List<NewsCard>> getNews() async {
    try {
      // Fixed string interpolation - use $ not {$}
      Response res = await dio.get(
        "https://gnews.io/api/v4/top-headlines?country=eg&category=$category&apikey=0effb16b7ab8aad37a78efa9afe9a505"
      );
      
      List<NewsCard> newsList = [];
      
      if (res.data['articles'] != null) {
        for (var item in res.data['articles']) {
          newsList.add(NewsCard(
            imagePath: item['image'] ?? 'assets/images/placeholder.jpg',
            title: item['title'] ?? 'No Title',
            description: item['description'] ?? 'No Description',
            category: category,
          ));
        }
      }
      
      return newsList;
    } catch (e) {
      print('Error fetching news: $e');
      return [];
    }
  }
}
