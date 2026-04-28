import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/api/end_point.dart';
import 'package:news_app/model/NewsRecponse.dart';
import 'package:news_app/model/sourceResponse.dart';
class ApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=183d159ff8d149b6ae0b48f3eb58e422
 static Future<SourceResponse> getSources({required String categoryId})async{
  Uri url = Uri.https(EndPoint.baseUrl,
  EndPoint.sourceApi,{
    'apiKey' : EndPoint.apiKey,
        'category' : categoryId
      }
  );
  try{
    var response = await http.get(url);
    String responseBody = response.body;
    var json = jsonDecode(responseBody);
    return SourceResponse.fromJson(json);
  }catch(e){
throw e;
  }

}

//https://newsapi.org/v2/everything?q=bitcoin&apiKey=183d159ff8d149b6ae0b48f3eb58e422
 static Future<NewsRecponse> grtNewsBySourceId(String query)async{
  Uri url =Uri.https(EndPoint.baseUrl,EndPoint.newsApi,
  {
    'apiKey' : EndPoint.apiKey,
    'q' : query
  }
  );
  try{
    var response = await http.get(url);
    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    print(json);
    return NewsRecponse.fromJson(json);
  }catch(e){
    rethrow;
  }

}
}