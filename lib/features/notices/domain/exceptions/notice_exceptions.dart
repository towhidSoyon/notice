sealed class NoticeException implements Exception {
  final String message;
  const NoticeException(this.message);

  @override
  String toString() => message;
}

class NetworkException extends NoticeException {
  const NetworkException([super.message = 'Network error occurred.']);
}

class ServerException extends NoticeException {
  const ServerException([super.message = 'Server error occurred.']);
}

class NoticeNotFoundException extends NoticeException {
  const NoticeNotFoundException([super.message = 'Notice not found.']);
}
