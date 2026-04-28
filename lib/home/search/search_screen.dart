import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/home/news/news_item.dart';
import 'package:news_app/model/NewsRecponse.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  List<News> searchResults = [];
  bool isLoading = false;

  Future<void> fetchSearchResults(String query) async {
    if (query.isEmpty) {
      setState(() {
        searchResults = [];
      });
      return;
    }

    setState(() => isLoading = true);

    try {
      final results = await ApiManager.grtNewsBySourceId(query);
      setState(() {
        searchResults = results.articles ?? [];
      });
    } catch (e) {
      rethrow;
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: const Text('',),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              cursorColor:Theme.of(context).splashColor,
              style: Theme.of(context).textTheme.labelLarge,
              controller: searchController,
              onChanged: fetchSearchResults,
              decoration: const InputDecoration(
                hintText: 'Search for news...',
                border: OutlineInputBorder(
                  borderSide: BorderSide.none
                ),
              ),
            ),
          ),
    Expanded(
    child: ListView.builder(
    itemCount: searchResults.length,

    itemBuilder: (context, index) {
    final news = searchResults[index];
    return Padding(
      padding:  EdgeInsets.only(bottom: height*0.02),
      child: NewsItem(news: news),
    ); // ✅ نفس الكارت المستخدم في الصفحة الرئيسية
    },
    ),
    )
        ],
      ),
    );
  }
}