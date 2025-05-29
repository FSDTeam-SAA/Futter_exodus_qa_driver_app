import 'package:exodus_diver/core/network/api_result.dart';
import 'package:exodus_diver/data/models/user_profile_models/notification.dart';

abstract class NotificationRepository {
  Future<ApiResult<List<NotificationModel>>> getAllNotifications();
  Future<ApiResult<NotificationModel>> markAsRead();
}
