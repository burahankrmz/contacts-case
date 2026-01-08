import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/usecases/create_user_usecase.dart';
import 'package:contacts/features/contacts/usecases/update_user_usecase.dart';
import 'package:contacts/utils/base_response.dart';
import 'package:contacts/utils/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

abstract class ContactsRepository {
  Future<Result<void, Exception>> saveContactToPhone(ContactUser savingContact);
  Future<Result<List<ContactUser>, Exception>> getContacts(
    List<ContactUser> deviceContacts,
  );
  Future<List<ContactUser>> getDeviceContacts();
  Future<Result<ContactUser, Exception>> getUser(ContactUser user);
  Future<Result<ContactUser, Exception>> createUser(
    CreateUserUsecase createUserUseCase,
  );
  Future<Result<ContactUser, Exception>> updateUser(
    ContactUser user,
    UpdateUserUsecase updateUserUseCase,
  );
  Future<Result<void, Exception>> deleteUser(ContactUser user);
  Future<Result<String, Exception>> uploadImage(XFile imageFile);
}

final class ContactsRepositoryImpl implements ContactsRepository {
  const ContactsRepositoryImpl({
    required this.dioClient,
  });

  final Dio dioClient;

  @override
  Future<Result<void, Exception>> saveContactToPhone(
    ContactUser savingContact,
  ) async {
    Contact newContact = Contact(
      name: Name(first: savingContact.firstName, last: savingContact.lastName),
      phones: [Phone(savingContact.phoneNumber)],
    );

    try {
      await FlutterContacts.insertContact(newContact);
      return Success(null);
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to save contact to phone'));
    }
  }

  @override
  Future<Result<List<ContactUser>, Exception>> getContacts(
    List<ContactUser> deviceContacts,
  ) async {
    try {
      final response = await dioClient.get("/api/User/GetAll");
      final result = BaseResponse.fromMap(response.data);

      if (result.success) {
        final List<ContactUser> contactUsers = (result.data["users"] as List)
            .map((data) {
              final phone = (data["phoneNumber"] ?? "").toString();

              final existsOnDevice = deviceContacts.any(
                (c) => c.phoneNumber == phone,
              );
              return ContactUser.fromMap(data, existsOnDevice);
            })
            .toList();
        return Success(contactUsers);
      } else {
        return Failure(Exception('Failed to fetch contacts'));
      }
    } catch (e) {
      return Failure(Exception('Failed to fetch contacts'));
    }
  }

  @override
  Future<List<ContactUser>> getDeviceContacts() async {
    try {
      if (await FlutterContacts.requestPermission()) {
        final deviceContacts = await FlutterContacts.getContacts(
          withProperties: true,
          withPhoto: true,
        );
        final contactsUserList = deviceContacts
            .where((c) => c.phones.isNotEmpty)
            .map((c) {
              final firstName = (c.name.first).trim();
              final lastName = (c.name.last).trim();

              final phoneObj = c.phones.first;
              final phone = (phoneObj.normalizedNumber.isNotEmpty)
                  ? phoneObj.normalizedNumber
                  : phoneObj.number;

              final firstCharacter = firstName.isNotEmpty
                  ? firstName.characters.first
                  : '#';

              return ContactUser(
                id: c.id,
                createdAt: DateTime.now().toIso8601String(),
                firstName: firstName,
                lastName: lastName,
                phoneNumber: phone,
                profileImageUrl: "xxxx",
                firstCharacter: firstCharacter,
              );
            })
            .toList();
        return contactsUserList;
      }
      return [];
    } catch (e) {
      debugPrint(e.toString());
      return [];
    }
  }

  @override
  Future<Result<ContactUser, Exception>> getUser(ContactUser user) async {
    try {
      final response = await dioClient.put("/api/User/${user.id}");
      final result = BaseResponse.fromMap(response.data);
      if (result.success) {
        final user = ContactUser.fromMap(result.data);
        return Success(user);
      } else {
        return Failure(Exception('Failed to get user'));
      }
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to to get user'));
    }
  }

  @override
  Future<Result<ContactUser, Exception>> createUser(
    CreateUserUsecase createUserUseCase,
  ) async {
    try {
      final response = await dioClient.post(
        "/api/User/",
        data: createUserUseCase.toMap(),
      );
      final result = BaseResponse.fromMap(response.data);
      if (result.success) {
        final user = ContactUser.fromMap(result.data);
        return Success(user);
      } else {
        return Failure(Exception('Failed to create user'));
      }
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to create user'));
    }
  }

  @override
  Future<Result<ContactUser, Exception>> updateUser(
    ContactUser user,
    UpdateUserUsecase updateUserUseCase,
  ) async {
    try {
      final response = await dioClient.put(
        "/api/User/${user.id}",
        data: updateUserUseCase.toMap(),
      );
      final result = BaseResponse.fromMap(response.data);
      if (result.success) {
        final user = ContactUser.fromMap(result.data);
        return Success(user);
      } else {
        return Failure(Exception('Failed to update user'));
      }
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to update user'));
    }
  }

  @override
  Future<Result<void, Exception>> deleteUser(ContactUser user) async {
    try {
      final response = await dioClient.delete("/api/User/${user.id}");
      final result = BaseResponse.fromMap(response.data);
      if (result.success) {
        return Success(null);
      } else {
        return Failure(Exception('Failed to delete user'));
      }
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to delete user'));
    }
  }

  @override
  Future<Result<String, Exception>> uploadImage(XFile imageFile) async {
    try {
      String? mimeType = lookupMimeType(imageFile.path);

      if (mimeType == null) {
        debugPrint('MIME type belirlenemedi');
      }

      List<String> mimeTypeData = mimeType!.split('/');
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.name,
          contentType: DioMediaType(mimeTypeData[0], mimeTypeData[1]),
        ),
      });

      final response = await dioClient.post(
        "/api/User/UploadImage",
        data: formData,
      );
      final result = BaseResponse.fromMap(response.data);
      if (result.success) {
        return Success(result.data["imageUrl"]);
      } else {
        return Failure(Exception('Failed to upload image'));
      }
    } catch (e) {
      debugPrint(e.toString());
      return Failure(Exception('Failed to upload image'));
    }
  }
}
