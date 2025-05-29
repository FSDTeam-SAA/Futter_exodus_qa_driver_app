class SocketConnectionException implements Exception {
  final String message;
  SocketConnectionException(this.message);
}

class SocketDisconnectedException implements Exception {
  final String message;
  SocketDisconnectedException(this.message);
}