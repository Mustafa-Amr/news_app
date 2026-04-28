import 'package:news_app/api/api_manager.dart';
import 'package:news_app/data/repository/sources/data_source/remote/source_remote_data_source.dart';
import 'package:news_app/model/sourceResponse.dart';

class SourceRemoteDataSourceImpl implements SourceRemoteDataSource{
  ApiManager apiManager;
  SourceRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<SourceResponse> getSources(String categoryId) async {
   return apiManager.getSources(categoryId: categoryId);

  }
  
}