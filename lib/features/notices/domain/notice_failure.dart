/// Why a notice call failed. The UI picks a friendly message from the type;
/// raw error text never reaches the screen.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

/// No connection, or the request never got an answer.
final class NetworkFailure extends NoticeFailure {
  const NetworkFailure();
}

/// The server answered with an error.
final class ServerFailure extends NoticeFailure {
  const ServerFailure(this.statusCode);

  final int? statusCode;
}
