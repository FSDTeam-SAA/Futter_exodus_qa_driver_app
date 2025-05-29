import 'package:exodus_diver/core/constants/app/key_constants.dart';
import 'package:exodus_diver/core/services/secure_store_services.dart';

import '../../../core/constants/socket/socket_constants.dart';
import '../../../core/services/socket_service.dart';

class CheckAuthStatusUsecase {
  final SecureStoreServices _secureStoreServices;

  CheckAuthStatusUsecase(this._secureStoreServices);

  Future<String?> call() async {
    final token = await _secureStoreServices.retrieveData(
      KeyConstants.accessToken,
    );
    if (token == null) {
      return null; // Token is invalid
    }

    SocketService().initializeSocket(SocketConstants.serverUrl, token);

    final role = await _secureStoreServices.retrieveData(KeyConstants.role);
    return role; // Return the role if token and role are valid
  }
}
