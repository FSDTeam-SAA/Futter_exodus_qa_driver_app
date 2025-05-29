// import 'package:exodus_diver/core/error/socket_exceptions.dart';
// import 'package:exodus_diver/data/models/socket/location_model.dart';
// import 'package:exodus_diver/domain/repositories/socket/socket_repository.dart';

// import '../../../domain/entities/location_entity.dart';
// import '../../../domain/repositories/socket/socket_remote_data_source.dart';

// class SocketRepositoryImpl implements SocketRepository {
//   final SocketRemoteDataSource remoteDataSource;

//   SocketRepositoryImpl({required this.remoteDataSource});

//   @override
//   Future<void> connect(String token) async {
//     try {
//       await remoteDataSource.connect(token);
//     } catch (e) {
//       throw SocketConnectionException('Failed to connect: ${e.toString()}');
//     }
//   }

//   @override
//   Future<void> disconnect() async {
//     try {
//       await remoteDataSource.disconnect();
//     } catch (e) {
//       throw SocketDisconnectionException('Failed to disconnect: ${e.toString()}');
//     }
//   }

//   @override
//   Future<void> joinUserRoom(String userId) async {
//     try {
//       await remoteDataSource.joinUserRoom(userId);
//     } catch (e) {
//       // throw SocketOperationException('Failed to join user room: ${e.toString()}');
//     }
//   }

//   @override
//   Future<void> joinBusLive(String busId) async {
//     try {
//       await remoteDataSource.joinBusLive(busId);
//     } catch (e) {
//       // throw SocketOperationException('Failed to join bus live: ${e.toString()}');
//     }
//   }

//   @override
//   Future<void> sendLocation(LocationEntity location) async {
//     try {
//       await remoteDataSource.sendLocation(LocationModel.fromEntity(location));
//     } catch (e) {
//       // throw SocketOperationException('Failed to send location: ${e.toString()}');
//     }
//   }

//   @override
//   Stream<LocationEntity> get liveLocationStream {
//     try {
//       return remoteDataSource.liveLocationStream.map((model) => model.toEntity());
//     } catch (e) {
//       throw SocketOperationException('Failed to get location stream: ${e.toString()}');
//     }
//   }

//   @override
//   Stream<dynamic> get notificationStream {
//     try {
//       return remoteDataSource.notificationStream;
//     } catch (e) {
//       throw SocketOperationException('Failed to get notification stream: ${e.toString()}');
//     }
//   }
// }