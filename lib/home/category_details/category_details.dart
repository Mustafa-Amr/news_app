import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/home/category_details/source_tab_widget.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/utils/app_colors.dart';

class CategoryDetails extends StatefulWidget {
  final Category category;
  const CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManager.getSources(categoryId: widget.category.id),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.greyColor,
              ),
            );
          }else if(snapshot.hasError){
            return Column(
              children: [
                Text('something'),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.greyColor),
                    onPressed: (){
                    ApiManager.getSources(categoryId:widget.category.id);
                    },
                    child: Text('try again',style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          if(snapshot.data?.status != 'ok'){
            return Column(
              children: [
                Text(snapshot.data!.message!),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.greyColor),
                    onPressed: (){
                      ApiManager.getSources(categoryId:widget.category.id );
                      setState(() {

                      });
                    },
                    child: Text('try again',style: Theme.of(context).textTheme.labelMedium,))
              ],
            );
          }
          var sourcesList = snapshot.data?.sources ?? [];
          return SourceTabWidget(sourcesList: sourcesList);
        },
    );
  }
}
