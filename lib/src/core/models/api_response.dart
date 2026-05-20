class ApiResponse<T> {
  const ApiResponse({
    required this.status,
    this.message,
    required this.data,
  });

  final String status;
  final String? message;
  final T data;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic value) mapper,
  ) {
    return ApiResponse<T>(
      status: json['status'] as String? ?? 'success',
      message: json['message'] as String?,
      data: mapper(json['data']),
    );
  }
}
