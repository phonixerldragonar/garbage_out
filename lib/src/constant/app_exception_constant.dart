
class AppExceptionConstant {
  static const jsMessageKey = 'message';

  static const connectionTimeout = 'Connection timeout. Please try again later.';
  static const sendTimeout = 'Send timeout. Please check your internet connection.';
  static const receiveTimeout = 'Receive timeout. Server is taking too long to respond.';
  static const badCertificate = 'Bad certificate. Unable to establish a secure connection.';
  static const badResponse = 'Bad response from the server.';
  static const connectionError = 'Connection error. Please check your internet connection.';
  static const cancelled = 'Request was cancelled.';
  static const unknownError = 'An unknown error occurred. Please try again.';
  static const unknownServerError = 'Unknown server error occurred. Please try again later.';

  // HTTP status code related messages
  static const err400 = 'Bad request. The server could not understand the request.';
  static const err401 = 'Unauthorized. Access is denied due to invalid credentials.';
  static const err403 = 'Forbidden. You do not have permission to access this resource.';
  static const err404 = 'Not found. The requested resource could not be found.';
  static const err422 = 'Unprocessable entity. The request was well-formed but was unable to be followed due to semantic errors.';
  static const err500 = 'Internal server error. Please try again later.';
  static const err502 = 'Bad gateway. The server received an invalid response.';
  static const err503 = 'Service unavailable. The server is currently unable to handle the request.';

  // Generic Errors
  static const missingToken = 'Missing Authorization Token. You failed to retrieve the Token';
  static const missingEmail = 'Verification Email not found in Response';
}
