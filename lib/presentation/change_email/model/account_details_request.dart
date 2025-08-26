class AccountDetailsRequest {
  final String? email;
  final String? mobile;
  final String verificationCode;
  final String securityCodeToken;
  final String? prefix;

  AccountDetailsRequest({
    this.email,
    this.mobile,
    required this.verificationCode,
    required this.securityCodeToken,
    this.prefix,
  }) : assert(
         email != null || mobile != null,
         'Either email or mobile must be provided',
       );

  factory AccountDetailsRequest.fromJson(Map<String, dynamic> json) {
    return AccountDetailsRequest(
      email: json['email'],
      mobile: json['mobile'],
      verificationCode: json['verificationCode'] ?? '',
      securityCodeToken: json['securityCodeToken'] ?? '',
      prefix: json['prefix'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (email != null) 'email': email,
      if (mobile != null) 'mobile': mobile,
      'verificationCode': verificationCode,
      'securityCodeToken': securityCodeToken,
      if (prefix != null) 'prefix': prefix,
    };
  }
}
