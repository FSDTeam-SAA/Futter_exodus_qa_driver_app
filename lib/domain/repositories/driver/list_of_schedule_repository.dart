import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';

abstract class ListOfScheduleRepository {
  Future<ApiResult<List<ScheduleModel>>> getListOfSchedules();
}
