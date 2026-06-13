import '../../../../../features/result_ofunvsearch/data/model/un_model.dart';
import '../../../../api/api_consumer.dart';

class SearchRepo {

  final ApiConsumer api;

  SearchRepo(this.api);



  Future<List<UniversityModel>> search(
      String name,
      ) async {

    final response = await api.get(

      "/api/universities",

      queryParameters: {
        "search": name,
      },
    );

    final List data =
    response['data'];

    return data
        .map(
          (e) =>
          UniversityModel.fromJson(e),
    )
        .toList();
  }

}