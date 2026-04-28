import 'package:flutter/material.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/home/category_fragment/category_item.dart';
import 'package:news_app/home/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

typedef OnCategoryItemClick = void Function(Category);
class CategoryFragment extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick;
   CategoryFragment({super.key, required this.onCategoryItemClick});
List<Category> categoriesList =[];
  @override
  Widget build(BuildContext context) {
    final appThemeProvider = Provider.of<AppThemeProvider>(context);
    bool currentTheme = appThemeProvider.isDarkMode()? true : false;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    categoriesList = Category.getCategoryList(currentTheme);
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: width*0.04
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Good Morning \nHere is Some News For You',
          style: Theme.of(context).textTheme.headlineMedium,),
          Expanded(child: ListView.separated(
            padding: EdgeInsets.only(top: height*0.03),
              itemBuilder: (context, index) {
                return InkWell(
                    onTap: () {
                      onCategoryItemClick(categoriesList[index]);
                    },
                    child: CategoryItem(category:categoriesList[index],index: index, ));
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: height*0.02,);
              },
              itemCount: categoriesList.length
          )
          )
        ],
      ),
    );
  }
}
