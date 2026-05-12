import '../../../../api/api_consumer.dart';
import '../model/search_model.dart';

class SearchRepo {

  final ApiConsumer api;

  SearchRepo(this.api);



  Future<List<SearchModel>> search(
      String name,
      ) async {

    final response = await api.get(

      "/api/public-search",

      queryParameters: {
        "name": name,
      },
    );

    final List data =
    response['data'];

    return data
        .map(
          (e) =>
          SearchModel.fromJson(e),
    )
        .toList();
  }

}