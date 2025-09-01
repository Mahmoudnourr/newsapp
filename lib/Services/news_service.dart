import 'package:dio/dio.dart';
import 'package:newsapp/Models/NewsCard.dart';

class NewsService 
{
   final Dio dio;
   NewsService(this.dio);
   Future<List<NewsCard>> getgeneralnews() async 
   {
        Response res=await dio.get
        ("https://gnews.io/api/v4/top-headlines?country=eg&category=general&apikey=0effb16b7ab8aad37a78efa9afe9a505");
        List<NewsCard> newsList=[];
        for(var item in res.data['articles'] )
        {
          newsList.add(NewsCard(
            imagePath: item['image'],
            title: item['title'],
            description: item['description']
          ));
        }
        return newsList;
   }
}