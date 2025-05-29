import 'package:exodus_diver/core/network/api_result.dart';

abstract class ListOfRoutesRepository {
  Future<ApiResult<List<String>>> location();
}
