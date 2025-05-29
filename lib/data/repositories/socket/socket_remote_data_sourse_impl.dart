
// import 'dart:async';

// import 'package:socket_io_client/socket_io_client.dart' as IO;

// import '../../../core/constants/socket/socket_constants.dart';
// import '../../../core/error/socket_exceptions.dart';
// import '../../../domain/repositories/socket/socket_remote_data_source.dart';
// import '../../models/socket/location_model.dart';

// class SocketRemoteDataSourceImpl implements SocketRemoteDataSource {
//   late IO.Socket _socket;

//   @override
//   Future<void> connect(String token) async {
//     try {
//       _socket = IO.io(
//         SocketConstants.serverUrl,
//         IO.OptionBuilder()
//             .setTransports(['websocket'])
//             .disableAutoConnect()
//             .setAuth({'token': token})
//             .build(),
//       );

//       _socket.connect();
//     } catch (e) {
//       throw SocketConnectionException('Failed to connect to socket: $e');
//     }
//   }

//   @override
//   Future<void> disconnect() async {
//     _socket.disconnect();
//   }

//   @override
//   Future<void> joinUserRoom(String userId) async {
//     _socket.emit(SocketConstants.joinUserRoomEvent, userId);
//   }

//   @override
//   Future<void> joinBusLive(String busId) async {
//     _socket.emit(SocketConstants.joinBusLiveEvent, busId);
//   }

//   @override
//   Future<void> sendLocation(LocationModel location) async {
//     _socket.emit(SocketConstants.liveLocationEvent, location.toJson());
//   }

//   @override
// Stream<LocationModel> get liveLocationStream {
//   final controller = StreamController<LocationModel>();

//   _socket.on(SocketConstants.liveLocationEvent, (data) {
//     try {
//       final location = LocationModel.fromJson(data);
//       controller.add(location);
//     } catch (e) {
//       controller.addError('Invalid location data: $e');
//     }
//   });

//   return controller.stream;
// }


//   @override
//   Stream<dynamic> get notificationStream {
//     final controller = StreamController<dynamic>();
//     _socket.on(SocketConstants.notificationEvent, (data) {
//       controller.add(data);
//     });
//     return controller.stream;
//   }
// }

