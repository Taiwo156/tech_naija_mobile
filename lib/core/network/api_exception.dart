class ApiException implements Exception {
  ApiException(this._messages);

  final List<String> _messages;

  String get message {
    return _messages.join(', ');
  }
}
