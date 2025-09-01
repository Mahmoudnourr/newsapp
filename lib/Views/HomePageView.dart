import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Models/CardModel.dart';
import 'package:newsapp/Models/NewsCard.dart';
import 'package:newsapp/Services/news_service.dart';
import 'package:newsapp/Widgets/CardWidget.dart';
import 'package:newsapp/Widgets/NewsCardWidget.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Cardmodel> categoryList = [
    Cardmodel(title: "Business", image: "assets/images/bus.jpg"),
    Cardmodel(title: "Entertainment", image: "assets/images/ent.jpg"),
    Cardmodel(title: "General", image: "assets/images/gen.jpg"),
    Cardmodel(title: "Health", image: "assets/images/hel.jpg"),
    Cardmodel(title: "Science", image: "assets/images/sci.webp"),
    Cardmodel(title: "Sports", image: "assets/images/spo.avif"),
    Cardmodel(title: "Technology", image: "assets/images/tec.jpg"),
  ];
  List<NewsCard> newsList = [];
  @override
  void initState()  {
    super.initState();
      fetchNews();
  }
  Future<void> fetchNews() async {
    newsList=await NewsService(Dio()).getgeneralnews();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: CustomScrollView(
        slivers: [
          // Header Section
          SliverToBoxAdapter(child: _buildHeader()),

          // Categories Section
          SliverToBoxAdapter(child: _buildCategoriesSection()),

          // News Header Section
          SliverToBoxAdapter(child: _buildNewsHeader()),

          // News List Section
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return NewsCardWidget(newsCard: newsList[index]);
            }, childCount: newsList.length),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      margin: EdgeInsets.only(top: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "News",
            style: TextStyle(
              fontSize: 28,
              color: Colors.black87,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            "Cloud",
            style: TextStyle(
              fontSize: 28,
              color: Colors.orange,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Container(
      height: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              "Categories",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categoryList.length,
              itemBuilder: (context, index) {
                return CardWidget(
                  title: categoryList[index].title,
                  image: categoryList[index].image,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Latest News",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          TextButton(
            onPressed: () {
              // Handle see all action
            },
            child: Text(
              "See All",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
