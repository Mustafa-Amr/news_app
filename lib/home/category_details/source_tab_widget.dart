import 'package:flutter/material.dart';
import 'package:news_app/home/category_details/widget/source_name.dart';
import 'package:news_app/home/news/news_widget.dart';
import 'package:news_app/model/sourceResponse.dart';
import 'package:news_app/utils/app_colors.dart';

class SourceTabWidget extends StatefulWidget {
  final List<Sources>sourcesList;
   SourceTabWidget({super.key,required this.sourcesList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
   int selectedIndex =0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: widget.sourcesList.length,
        child: Column(
          children: [
            TabBar(
              tabAlignment: TabAlignment.start,
              dividerColor: AppColors.transparentColor,
              indicatorColor: Theme.of(context).splashColor,
              isScrollable: true,
                onTap: (index) {
                selectedIndex = index;
                setState(() {

                });
                },
                tabs: widget.sourcesList.map((sources){
              return SourceName(sources: sources,
                  isSelected: selectedIndex == widget.sourcesList.indexOf(sources)
              );
    }).toList()),
            Expanded(child: NewsWidget(sources: widget.sourcesList[selectedIndex]))
          ],
        )
    );
  }
}
