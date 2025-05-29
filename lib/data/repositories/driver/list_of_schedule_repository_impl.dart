import 'package:exodus_diver/core/constants/api/api_driver_constant.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';
import 'package:exodus_diver/domain/repositories/driver/list_of_schedule_repository.dart';

import '../../../core/network/api_client.dart';

class ListOfScheduleRepositoryImpl implements ListOfScheduleRepository {
  final ApiClient _apiClient;

  ListOfScheduleRepositoryImpl({required ApiClient apiClient})
    : _apiClient = apiClient;

  @override
  Future<ApiResult<List<ScheduleModel>>> getListOfSchedules() async {
    return _apiClient.get(
      ApiDriverEndpoints.getListOfSchedules,
      fromJsonT:
          (json) =>
              (json as List)
                  .map((item) => ScheduleModel.fromJson(item))
                  .toList(),
    );
  }
}
