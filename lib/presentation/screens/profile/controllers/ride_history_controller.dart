import 'dart:async';

import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/data/models/ticket/ticket_model.dart';
import 'package:exodus_diver/domain/usecases/userProfile/ride_history_usecase.dart';
import 'package:exodus_diver/presentation/core/services/app_data_store.dart';

class RideHistoryController extends BaseController {
  final RideHistoryUsecase _rideHistoryUsecase;

  // final _getAllRideHistoryController = StreamController<List<TicketModel>>.broadcast();

  RideHistoryController(this._rideHistoryUsecase);

  // Ride History List
  // Stream<List<TicketModel>> get getAllRideHistoryListStream =>
  //     _getAllRideHistoryController.stream;

  Future<List<TicketModel>> getAllRideHistory() async {
    final result = await _rideHistoryUsecase.call();
    if (result is ApiSuccess<List<TicketModel>>) {
      final rideHistoryData = result.data;
      // _getAllRideHistoryController.add(rideHistoryData);
      AppDataStore().updateRideHistory(rideHistoryData);

      dPrint("Ride History -> ${rideHistoryData.first.busNumber}");
      return rideHistoryData;
    } else {
      final message = (result as ApiError).message;
      AppDataStore().updateRideHistory([]);
      dPrint("Ride History -> $message");
      return [];
    }
  }

  // @override
  // void dispose() {
  //   AppDataStore().rideHistoryClose();
  //   super.dispose();
  // }
}
