import 'package:exodus_diver/core/constants/api/api_driver_constant.dart';
import 'package:exodus_diver/core/network/api_client.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/domain/repositories/driver/ticket_scan_repository.dart';

class TicketScanImpl implements TicketScanRepository {
  final ApiClient _apiClient;

  TicketScanImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<ApiResult<void>> scanTicket(String id, String ticketId) async {
    return await _apiClient.patch<void>(
      ApiDriverEndpoints.ticketScanQr,
      data: {
        "id" : id,
        "secret": ticketId},
      fromJsonT: (json) => {},
    );
  }
}
