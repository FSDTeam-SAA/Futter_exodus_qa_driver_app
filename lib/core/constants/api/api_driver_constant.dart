class ApiDriverEndpoints {
  // static const String baseDomain = 'http://192.168.40.213:5000';
  static const String baseDomain = 'https://exodus-backend-59hw.onrender.com';
  static const String baseUrl = '$baseDomain/api/v1';
  // static const String baseUrl = 'https://exodus-backend-59hw.onrender.com';

  static const String refreshToken = '/auth/refresh-token';
  // Auth
  static const String login = '/auth/login';
  static const String verifyOtp = '/auth/verify';
  // static const String forgetPassword = '/auth/forget';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';
  static const String getUserData = '/auth/user-data';

  /// [Driver] Endpoints
  ///
  static const String getListOfSchedules = '/drivers/schedule';
  static const String getTripDetails = '/ticket/all-ticket';
  static const String ticketScanQr = '/ticket/scan-qr';
}
