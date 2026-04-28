import 'package:news_app/data/repository/sources/data_source/remote/impl/source_remote_data_source_impl.dart';
import 'package:news_app/data/repository/sources/repository/source_repository.dart';
import 'package:news_app/model/sourceResponse.dart';

class SourceRepositoryImpl implements SourceRepository{
  SourceRemoteDataSourceImpl remoteDataSource;
  SourceRepositoryImpl({required this.remoteDataSource});
  @override
  Future<SourceResponse> getSources(String categoryId) {
   return remoteDataSource.getSources(categoryId);

  }

}