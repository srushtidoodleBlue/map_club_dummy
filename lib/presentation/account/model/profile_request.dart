class ProfileRequest {
  final String firstName;
  final String lastName;
  final String birthDate;
  final String gender;
  final String city;
  final String pin;

  ProfileRequest({
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    required this.gender,
    required this.city,
    required this.pin,
  });

  factory ProfileRequest.fromJson(Map<String, dynamic> json) {
    return ProfileRequest(
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      birthDate: json['birthDate'] ?? '',
      gender: json['gender'] ?? '',
      city: json['city'] ?? '',
      pin: json['pin'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'birthDate': birthDate,
      'gender': gender,
      'city': city,
      'pin': pin,
    };
  }
}
