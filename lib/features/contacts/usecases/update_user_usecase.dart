class UpdateUserUsecase {
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String profileUrl;
  UpdateUserUsecase({
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.profileUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      "firstName": firstName,
      "lastName": lastName,
      "phoneNumber": phoneNumber,
      "profileImageUrl": profileUrl,
    };
  }
}
