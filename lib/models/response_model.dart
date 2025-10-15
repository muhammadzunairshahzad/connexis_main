class ResponseModel {
  final int status;
  final String? message;
  final dynamic body;

  ResponseModel({required this.status, this.message, this.body});

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    json['data'] = json['data'] ?? Map<String, dynamic>();
    print("Res model: ${json['data']}");
    return ResponseModel(
      status: json['isResponse'] ?? 0,
      message: json['message'],
      body: json['data'],
    );
  }
}
