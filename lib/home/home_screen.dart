import 'package:flutter/material.dart';
import 'package:news_app/home/category_details/category_details.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/home/category_fragment/category_fragment.dart';
import 'package:news_app/home/drawer/home_drawer.dart';
import 'package:news_app/home/search/search_screen.dart';
import 'package:news_app/model/NewsRecponse.dart';
import 'package:news_app/utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<News> allNews =[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory == null?
        'Home':
          selectedCategory!.title,
        style: Theme.of(context).textTheme.headlineLarge,),
        centerTitle: true,
        actions: [
          InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(),));
              },
              child: Icon(Icons.search)),
        ],
      ),
      drawer: Drawer(
        backgroundColor: AppColors.blackColor,
        child: HomeDrawer(onDrawerItemClick: onDrawerItemClick,),
      ),
      body: selectedCategory == null ?
      CategoryFragment(onCategoryItemClick:onCategoryItemClick ,) :
          CategoryDetails(category: selectedCategory!,),
    );
  }
  Category? selectedCategory;
  void onCategoryItemClick(Category newSelectedCategory){
    selectedCategory = newSelectedCategory;
    setState(() {

    });
  }
  void onDrawerItemClick(){
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {

    });
  }
}
