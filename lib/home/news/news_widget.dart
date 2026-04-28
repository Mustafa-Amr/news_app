import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/home/news/news_item.dart';
import 'package:news_app/model/NewsRecponse.dart';
import 'package:news_app/model/sourceResponse.dart';
import 'package:news_app/utils/app_colors.dart';

class NewsWidget extends StatefulWidget {
  final Sources sources;
  const NewsWidget({super.key,required this.sources});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder<NewsRecponse>(
        future: ApiManager.grtNewsBySourceId(widget.sources.id??''),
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
                Text('Something went wrong',
                style: Theme.of(context).textTheme.labelMedium,),
                ElevatedButton(onPressed: (){
                  ApiManager.grtNewsBySourceId(widget.sources.id?? '');
                  setState(() {

                  });
                },
                    child: Text('Try Again',
                      style: Theme.of(context).textTheme.labelMedium,
                    ))

              ],
            );
          }
          if(snapshot.data!.status != 'ok'){
            return Column(
              children: [
                Text(snapshot.data!.message!,
                  style: Theme.of(context).textTheme.labelMedium,),
                ElevatedButton(onPressed: (){
                  ApiManager.grtNewsBySourceId(widget.sources.id?? '');
                  setState(() {

                  });
                },
                    child: Text('Try Again',
                      style: Theme.of(context).textTheme.labelMedium,
                    ))

              ],
            );
          }
          var newsList =snapshot.data?.articles ?? [];
          return ListView.separated(
            padding: EdgeInsets.only(
              top: height*0.02
            ),
              itemBuilder: (context, index) {
                return NewsItem(news: newsList[index]);
              },
            separatorBuilder: (context, index) =>
                SizedBox(height:height*0.02 ,),
            itemCount: newsList.length,

          );
        },
    );
  }
}
