import 'package:exodus_diver/core/di/service_locator.dart';
import 'package:exodus_diver/data/repositories/auth_repository_impl.dart';
import 'package:exodus_diver/data/repositories/driver/list_of_schedule_repository_impl.dart';
import 'package:exodus_diver/data/repositories/driver/ticket_scan_impl.dart';
import 'package:exodus_diver/data/repositories/driver/trip_details_impl.dart';
import 'package:exodus_diver/domain/repositories/auth_repository.dart';
import 'package:exodus_diver/domain/repositories/driver/list_of_schedule_repository.dart';
import 'package:exodus_diver/domain/repositories/driver/ticket_scan_repository.dart';
import 'package:exodus_diver/domain/repositories/driver/trip_details_repository.dart';

void setupRepository() {
  sl.registerCachedFactory<AuthRepository>(
    () => AuthRepositoryImpl(apiClient: sl()),
  );

  /// [Driver Repository]
  sl.registerCachedFactory<ListOfScheduleRepository>(
    () => ListOfScheduleRepositoryImpl(apiClient: sl()),
  );

  sl.registerCachedFactory<TripDetailsRepository>(
    () => TripDetailsImpl(apiClient: sl()),
  );

  sl.registerCachedFactory<TicketScanRepository>(
    () => TicketScanImpl(apiClient: sl()),
  );
}
