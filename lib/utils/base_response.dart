final class BaseResponse {
  final bool success;
  final Map<String, dynamic> data;
  final num status;
  final List<String>? messages;

  BaseResponse({
    required this.success,
    required this.data,
    required this.status,
    required this.messages,
  });

  factory BaseResponse.fromMap(Map<String, dynamic> map) {
    return BaseResponse(
      success: map['success'],
      data: map['data'],
      status: map['status'],
      messages: map['messages'],
    );
  }
}
