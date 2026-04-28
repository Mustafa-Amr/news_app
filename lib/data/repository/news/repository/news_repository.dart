import 'package:news_app/model/NewsRecponse.dart';

abstract class NewsRepository {
 Future<NewsRecponse> getNewsBySourceId(String sourceId);
}