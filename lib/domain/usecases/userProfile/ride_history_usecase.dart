import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/ticket/ticket_model.dart';
import 'package:exodus_diver/domain/repositories/ride_history_repository.dart';

class RideHistoryUsecase {
  final RideHistoryRepository _rideHistoryRepository;

  RideHistoryUsecase(this._rideHistoryRepository);

  Future<ApiResult<List<TicketModel>>> call() async {
    return await _rideHistoryRepository.getAllRideHistory();
  }
}
