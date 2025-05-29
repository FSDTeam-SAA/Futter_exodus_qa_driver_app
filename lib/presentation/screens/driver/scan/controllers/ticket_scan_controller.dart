import 'package:exodus_diver/core/controller/base_controller.dart';
import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/core/services/navigation_service.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/domain/repositories/driver/ticket_scan_repository.dart';

class TicketScanController extends BaseController {
  final TicketScanRepository _ticketScanRepository;

  TicketScanController({required TicketScanRepository ticketScanRepository})
    : _ticketScanRepository = ticketScanRepository;

  Future<void> scanTicket(String id, String ticketId) async {
    setLoading(true);

    try {
      final result = await _ticketScanRepository.scanTicket(id, ticketId);

      if (result is ApiSuccess<void>) {
        NavigationService().backtrack();
      }
    } catch (e) {
      dPrint(e);
    }

    setLoading(false);
  }
}
