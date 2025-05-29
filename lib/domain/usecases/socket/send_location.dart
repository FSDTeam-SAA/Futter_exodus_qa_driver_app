// import 'package:exodus_diver/data/models/socket/location_model.dart';

// import '../../../core/error/socket_exceptions.dart';
// import '../../repositories/socket/socket_remote_data_source.dart';

// class SendLocation {
//   final SocketRemoteDataSource repository;

//   SendLocation(this.repository);

//   Future<void> call(LocationModel location) async {
//     try {
//       await repository.sendLocation(location);
//     } on SocketConnectionException {
//       rethrow;
//     }
//   }
// }
