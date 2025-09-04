enum WebServiceError {
  noInternetConnection,
  badRequestException,
  unAuthorizedException,
  notFound,
  serverException,
}

extension WebServiceErrorExtn on WebServiceError {
  String get errorString {
    switch (this) {
      case WebServiceError.noInternetConnection:
        return 'No Internet Connection';
      case WebServiceError.badRequestException:
        return 'Bad Request';
      case WebServiceError.serverException:
        return 'Could not connect to the server';
      case WebServiceError.notFound:
        return 'Information is not currently available';
      default:
        return 'Something went wrong';
    }
  }
}
