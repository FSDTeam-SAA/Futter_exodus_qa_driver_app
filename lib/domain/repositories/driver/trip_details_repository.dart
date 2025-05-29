import '../../../core/network/api_result.dart';
import '../../../data/models/driver/trip_details_model.dart';

abstract class TripDetailsRepository {
  /// Returns an [ApiResult] containing the trip details or an error.
  Future<ApiResult<List<TripDetailsModel>>> getTripDetails({
    required String busNumber,
    required String source,
    required String destination,
    required String date,
    required String time,
  });
}
