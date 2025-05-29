import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/data/models/driver/trip_details_model.dart';
import 'package:exodus_diver/domain/repositories/driver/trip_details_repository.dart';

class TripDetailsController extends BaseController {
  final TripDetailsRepository _tripDetailsRepository;

  TripDetailsController({required TripDetailsRepository tripDetailsRepository})
    : _tripDetailsRepository = tripDetailsRepository;

  Future<List<TripDetailsModel>> fetchTripDetails(
    String busNumber,
    String source,
    String destination,
    String date,
    String time,
  ) async {
    setLoading(true);
    setError("");

    try {
      final result = await _tripDetailsRepository.getTripDetails(
        busNumber: busNumber,
        source: source,
        destination: destination,
        date: date, // Example date
        time: time, // Example time
      );

      if (result is ApiSuccess<List<TripDetailsModel>>) {
        final tripDetails = result.data;
        dPrint("Trip Details: $tripDetails");
        return tripDetails;
      } else {
        final message = (result as ApiError).message;
        setError(message);
      }
    } catch (e) {
      setError(e.toString());
    } finally {
      setLoading(false);
    }
    // Throw an exception if no value is returned
    throw Exception("Failed to fetch trip details");
  }
}
