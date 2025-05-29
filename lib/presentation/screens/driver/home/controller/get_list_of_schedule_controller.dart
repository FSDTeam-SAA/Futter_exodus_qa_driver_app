import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/driver/schedule_model.dart';
import 'package:exodus_diver/domain/repositories/driver/list_of_schedule_repository.dart';

class GetListOfScheduleController extends BaseController {
  final ListOfScheduleRepository _listOfScheduleRepository;

  GetListOfScheduleController({
    required ListOfScheduleRepository listOfScheduleRepository,
  }) : _listOfScheduleRepository = listOfScheduleRepository;

  Future<List<ScheduleModel>> fetchSchedules() async {
    setLoading(true);
    setError("");
    try {
      final result = await _listOfScheduleRepository.getListOfSchedules();
      if (result is ApiSuccess<List<ScheduleModel>>) {
        return result.data;
      } else {
        final message = (result as ApiError).message;
        setError(message);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
    return [];
  }
}
