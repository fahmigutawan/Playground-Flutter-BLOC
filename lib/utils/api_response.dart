sealed class ApiResponse<T> {
  const ApiResponse();
}

class Loading<T> extends ApiResponse<T> {
  const Loading();
}

class Success<T> extends ApiResponse<T> {
  final T data;
  const Success(this.data);
}

class Error<T> extends ApiResponse<T> {
  final String message;
  const Error(this.message);
}