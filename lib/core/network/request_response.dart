class RequestResponse<T> {
  const RequestResponse({this.hasError = false, this.message = '', this.data});
  final bool hasError;
  final String message;
  final T? data;
}
