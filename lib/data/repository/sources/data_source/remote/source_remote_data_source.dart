import 'package:news_app/model/sourceResponse.dart';

abstract class SourceRemoteDataSource {
 Future<SourceResponse> getSources(String categoryId);
}