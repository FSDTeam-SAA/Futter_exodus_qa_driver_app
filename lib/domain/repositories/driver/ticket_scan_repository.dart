import 'package:exodus_diver/core/network/api_result.dart';

abstract class TicketScanRepository {
  /// Scans the ticket using the provided [ticketId].
  ///
  Future<ApiResult<void>> scanTicket(String id, String ticketId);

}