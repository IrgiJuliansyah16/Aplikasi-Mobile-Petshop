class ResponseData {
  String status;
  String message;

  ResponseData({
    required this.status,
    required this.message,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
      status: json['status'],
      message: json['message'],
    );
  }
}
