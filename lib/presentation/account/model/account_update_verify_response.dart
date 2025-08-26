class AccountUpdateVerifyResponse {
  final bool success;
  final List<AccountUpdateVerifyData> data;
  final String timestamp;

  AccountUpdateVerifyResponse({
    required this.success,
    required this.data,
    required this.timestamp,
  });

  factory AccountUpdateVerifyResponse.fromJson(Map<String, dynamic> json) {
    return AccountUpdateVerifyResponse(
      success: json['success'] ?? false,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => AccountUpdateVerifyData.fromJson(e))
              .toList() ??
          [],
      timestamp: json['timestamp'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data.map((e) => e.toJson()).toList(),
      'timestamp': timestamp,
    };
  }
}

class AccountUpdateVerifyData {
  final String securityCodeToken;

  AccountUpdateVerifyData({required this.securityCodeToken});

  factory AccountUpdateVerifyData.fromJson(Map<String, dynamic> json) {
    return AccountUpdateVerifyData(
      securityCodeToken: json['securityCodeToken'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'securityCodeToken': securityCodeToken};
  }
}
