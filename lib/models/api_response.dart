class ApiResponse {
  final bool status;
  final String data;
  final int? code;

  ApiResponse({required this.status, required this.data, this.code});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'],
      data: json['data'].toString(), 
      code: json['code'],
    );
  }
}
