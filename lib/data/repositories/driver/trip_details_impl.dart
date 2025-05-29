import 'package:exodus_diver/core/constants/api/api_driver_constant.dart';
import 'package:exodus_diver/core/network/api_client.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/driver/trip_details_model.dart';
import 'package:exodus_diver/domain/repositories/driver/trip_details_repository.dart';

class TripDetailsImpl implements TripDetailsRepository {
  final ApiClient _apiClient;

  TripDetailsImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<ApiResult<List<TripDetailsModel>>> getTripDetails({
    required String busNumber,
    required String source,
    required String destination,
    required String date,
    required String time,
  }) async {
    return await _apiClient.post(
      ApiDriverEndpoints.getTripDetails,
      data: {
        "busNumber": busNumber,
        "source": source,
        "destination": destination,
        "date": date,
        "time": time,
      },

      fromJsonT:
          (json) =>
              (json as List)
                  .map((item) => TripDetailsModel.fromJson(item))
                  .toList(),
    );
  }
}
