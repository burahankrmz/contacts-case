import 'package:hive_ce_flutter/hive_flutter.dart';

part 'contact_user.g.dart';

@HiveType(typeId: 0)
class ContactUser {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String createdAt;

  @HiveField(2)
  final String firstName;

  @HiveField(3)
  final String lastName;

  @HiveField(4)
  final String phoneNumber;

  @HiveField(5)
  final String profileImageUrl;

  @HiveField(6)
  final String firstCharacter;

  @HiveField(7)
  final bool isSavedDevice;

  ContactUser({
    required this.id,
    required this.createdAt,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.profileImageUrl,
    required this.firstCharacter,
    this.isSavedDevice = false,
  });

  String get fullName => "$firstName $lastName";

  String get fullNameLowerCase => '$firstName $lastName'.toLowerCase();

  ContactUser copyWith({
    String? id,
    String? createdAt,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImageUrl,
    String? firstCharacter,
    bool? isSavedDevice,
  }) {
    return ContactUser(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      firstCharacter: firstCharacter ?? this.firstCharacter,
      isSavedDevice: isSavedDevice ?? this.isSavedDevice,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'createdAt': createdAt,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'isSavedDevice': isSavedDevice,
    };
  }

  factory ContactUser.fromMap(Map<String, dynamic> map, [bool? isSavedDevice]) {
    return ContactUser(
      id: map['id'] as String,
      createdAt: map['createdAt'] as String,
      firstName: map['firstName'] as String,
      lastName: map['lastName'] as String,
      phoneNumber: map['phoneNumber'] as String,
      profileImageUrl: map['profileImageUrl'] as String,
      firstCharacter: (map['firstName'] as String)[0],
      isSavedDevice: isSavedDevice ?? false,
    );
  }

  @override
  String toString() {
    return 'ContactUser(id: $id, createdAt: $createdAt, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, profileImageUrl: $profileImageUrl)';
  }

  @override
  bool operator ==(covariant ContactUser other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.createdAt == createdAt &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.phoneNumber == phoneNumber &&
        other.profileImageUrl == profileImageUrl &&
        other.firstCharacter == firstCharacter &&
        other.isSavedDevice == isSavedDevice;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        createdAt.hashCode ^
        firstName.hashCode ^
        lastName.hashCode ^
        phoneNumber.hashCode ^
        profileImageUrl.hashCode ^
        firstCharacter.hashCode ^
        isSavedDevice.hashCode;
  }
}