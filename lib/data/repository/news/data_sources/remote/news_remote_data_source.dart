import 'package:news_app/model/NewsRecponse.dart';

abstract class NewsRemoteDataSource {
 Future<NewsRecponse> getNewsBySourceId(String sourceId);
}