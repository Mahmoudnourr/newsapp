import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Models/NewsCard.dart';
import 'package:newsapp/Services/news_service.dart';
import 'package:newsapp/Widgets/NewsCardWidget.dart';

class NewsCardBuilder extends StatefulWidget {
  final String category;
  const NewsCardBuilder({Key? key, required this.category}) : super(key: key);

  @override
  State<NewsCardBuilder> createState() => _NewsCardBuilderState();
}

class _NewsCardBuilderState extends State<NewsCardBuilder> {
  late Future<List<NewsCard>> newsFuture;
  
  @override
  void initState() {
    super.initState();
    newsFuture = _fetchNews();
  }
  
  @override
  void didUpdateWidget(NewsCardBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Rebuild when category changes
    if (oldWidget.category != widget.category) {
      newsFuture = _fetchNews();
    }
  }
  
  Future<List<NewsCard>> _fetchNews() {
    // Convert category to lowercase for API
    String apiCategory = widget.category.toLowerCase();
    return NewsService(dio: Dio(), category: apiCategory).getNews();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NewsCard>>(
      future: newsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SliverToBoxAdapter(
            child: Container(
              height: 200,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.orange),
                    SizedBox(height: 16),
                    Text(
                      'Loading ${widget.category} news...',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        
        if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: Container(
              height: 200,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 48, color: Colors.red),
                    SizedBox(height: 16),
                    Text(
                      'Error loading news',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Please check your internet connection',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return SliverToBoxAdapter(
            child: Container(
              height: 200,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.article_outlined, size: 48, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'No news available',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Try selecting a different category',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        
        return SliverList.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            return NewsCardWidget(newsCard: snapshot.data![index]);
          },
        );
      },
    );
  }
}
