import 'package:exodus_diver/core/constants/api/api_driver_constant.dart';

class SocketConstants {
  static const String serverUrl = ApiDriverEndpoints.baseDomain;
  static const String joinUserRoomEvent = 'joinUserRoom';
  static const String joinBusLiveEvent = 'joinBusLive';
  static const String liveLocationEvent = 'liveLocation';
  static const String notificationEvent = 'notification';
}