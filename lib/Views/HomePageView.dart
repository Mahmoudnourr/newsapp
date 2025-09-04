import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:newsapp/Models/CardModel.dart';
import 'package:newsapp/Models/NewsCard.dart';
import 'package:newsapp/Models/NewsCardBuilder.dart';
import 'package:newsapp/Services/news_service.dart';
import 'package:newsapp/Widgets/CardWidget.dart';
import 'package:newsapp/Widgets/NewsCardWidget.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = "general"; // Fixed: renamed from category to selectedCategory
  
  List<Cardmodel> categoryList = [
    Cardmodel(title: "General", image: "assets/images/gen.jpg"),
    Cardmodel(title: "Business", image: "assets/images/bus.jpg"),
    Cardmodel(title: "Entertainment", image: "assets/images/ent.jpg"),
    Cardmodel(title: "Health", image: "assets/images/hel.jpg"),
    Cardmodel(title: "Science", image: "assets/images/sci.webp"),
    Cardmodel(title: "Sports", image: "assets/images/spo.avif"),
    Cardmodel(title: "Technology", image: "assets/images/tec.jpg"),
  ];

  @override
  void initState() {
    super.initState();
  }

  void onCategorySelected(String newCategory) {
    setState(() {
      selectedCategory = newCategory; // Fixed: use different parameter name
    });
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

          // News List Section - Fixed: pass selectedCategory
          NewsCardBuilder(category: selectedCategory),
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
                  isSelected: selectedCategory.toLowerCase() == 
                             categoryList[index].title.toLowerCase(),
                  onTap: () => onCategorySelected(categoryList[index].title),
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
            "$selectedCategory News", // Show current category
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
