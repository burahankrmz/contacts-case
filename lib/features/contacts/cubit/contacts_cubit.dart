import 'package:bloc/bloc.dart';
import 'package:contacts/di/injector.dart';
import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/data/contacts_cache_service.dart';
import 'package:contacts/features/contacts/data/contacts_repository.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/usecases/create_user_usecase.dart';
import 'package:contacts/features/contacts/usecases/update_user_usecase.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:contacts/utils/result.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'contacts_state.dart';

class ContactsCubit extends Cubit<ContactsState> {
  ContactsCubit() : super(ContactsInitial());

  final contactsRepository = getIt<ContactsRepository>();
  final contactsCacheService = getIt<ContactsCacheRepository>();

  Future<void> init() async {
    getCacheContacts();
  }

  Future<void> getCacheContacts() async {
    final deviceContacts = await getDeviceContacts();
    final result = await contactsCacheService.getContacts();
    switch (result) {
      case Success(:final value):
        if (value.isNotEmpty) {
          emit(
            ContactsLoaded(
              deviceContacts: deviceContacts,
              contacts: sortContacts(value),
              pageState: ContactPageStates.contacts,
            ),
          );
          checkIsContactsSynchronized(deviceContacts);
        } else {
          getContacts(deviceContacts);
        }
      case Failure(:final exception):
        debugPrint("When contacts getting from cache something went wrong");
        emit(ContactsError(exception: exception));
    }
  }

  Future<void> checkIsContactsSynchronized(
    List<ContactUser> deviceContacts,
  ) async {
    final result = await contactsRepository.getContacts(deviceContacts);
    switch (result) {
      case Success(:final value):
        final currentState = state;
        if (currentState is ContactsLoaded) {
          if (areContactsSameById(currentState.contacts, value)) {
          } else {
            emit(
              ContactsLoaded(
                deviceContacts: deviceContacts,
                contacts: sortContacts(value),
                pageState: ContactPageStates.contacts,
              ),
            );
          }
        }
      case Failure(:final exception):
        debugPrint("When synchron checking something went wrong");
        emit(ContactsError(exception: exception));
    }
  }

  Future<void> getContacts(List<ContactUser> deviceContacts) async {
    final result = await contactsRepository.getContacts(deviceContacts);
    switch (result) {
      case Success(:final value):
        contactsCacheService.saveContacts(value);
        emit(
          ContactsLoaded(
            deviceContacts: deviceContacts,
            contacts: sortContacts(value),
            pageState: ContactPageStates.contacts,
          ),
        );
      case Failure(:final exception):
        emit(ContactsError(exception: exception));
    }
  }

  Future<List<ContactUser>> getDeviceContacts() async {
    final result = await contactsRepository.getDeviceContacts();
    return result;
  }

  Future<void> createNewContact(CreateUserUsecase createUserUsecase) async {
    final response = await contactsRepository.createUser(createUserUsecase);

    switch (response) {
      case Success(:final value):
      await Future.delayed(Duration(milliseconds: 300));
        changeLoadedPageState(ContactPageStates.contactAdded);
        creationUpdateContacts(value);
        await Future.delayed(Duration(seconds: 3));
        changeLoadedPageState(ContactPageStates.contacts);
      case Failure(:final exception):
        debugPrint(exception.toString());
    }
  }

  Future<void> updateContact(
    ContactUser willUpdatedUser,
    UpdateUserUsecase updateUserUseCase, {
    bool showMessage = true,
  }) async {
    final response = await contactsRepository.updateUser(
      willUpdatedUser,
      updateUserUseCase,
    );

    switch (response) {
      case Success():
        final changedUser = willUpdatedUser.copyWith(
          firstName: updateUserUseCase.firstName,
          lastName: updateUserUseCase.lastName,
          phoneNumber: updateUserUseCase.phoneNumber,
          profileImageUrl: updateUserUseCase.profileUrl,
        );
        if (showMessage) {
          showSuccessSnackBar("User is updated!");
        }
        savingUpdateContacts(changedUser);
      case Failure(:final exception):
        debugPrint(exception.toString());
    }
  }

  Future<void> updateContactPhoto(
    ContactUser willUpdatedUser,
    String imageUrl,
  ) async {
    final changedUser = willUpdatedUser.copyWith(profileImageUrl: imageUrl);
    savingUpdateContacts(changedUser);
  }

  Future<Result<ContactUser, Exception>> saveContactToPhone(
    ContactUser savingUser,
  ) async {
    final response = await contactsRepository.saveContactToPhone(savingUser);

    switch (response) {
      case Success():
        final savedUser = savingUser.copyWith(isSavedDevice: true);
        savingUpdateContacts(savedUser);
        return Success(savedUser);
      case Failure(:final exception):
        debugPrint(exception.toString());
        return Failure(exception);
    }
  }

  Future<void> deleteContact(ContactUser deletingUser) async {
    final response = await contactsRepository.deleteUser(deletingUser);

    switch (response) {
      case Success():
        showSuccessSnackBar("User is deleted!");
        deletionUpdateContacts(deletingUser);
      case Failure(:final exception):
        debugPrint(exception.toString());
    }
  }

  void changeLoadedPageState(ContactPageStates newPageState) {
    emit((state as ContactsLoaded).copyWith(pageState: newPageState));
  }

  void creationUpdateContacts(ContactUser newUser) {
    final currentState = state;
    if (currentState is ContactsLoaded) {
      final phone = newUser.phoneNumber;
      final existsOnDevice = currentState.deviceContacts.any(
        (c) => c.phoneNumber == phone,
      );
      final checkedNewUser = newUser.copyWith(isSavedDevice: existsOnDevice);
      final currentContacts = currentState.contacts;
      contactsCacheService.addContact(checkedNewUser);
      emit(
        currentState.copyWith(
          contacts: sortContacts([...currentContacts, checkedNewUser]),
        ),
      );
    }
  }

  void savingUpdateContacts(ContactUser savedUser) {
    contactsCacheService.updateContact(savedUser);
    final currentState = state;
    if (currentState is ContactsLoaded) {
      final currentContacts = currentState.contacts;

      final updatedContacts = currentContacts.map((c) {
        if (c.id == savedUser.id) {
          return savedUser;
        }
        return c;
      }).toList();

      emit(currentState.copyWith(contacts: sortContacts(updatedContacts)));
    }
  }

  void deletionUpdateContacts(ContactUser deletingUser) {
    final currentState = state;
    if (currentState is ContactsLoaded) {
      final currentContacts = currentState.contacts;

      contactsCacheService.deleteContact(deletingUser.id);
      emit(
        currentState.copyWith(
          contacts: sortContacts(
            currentContacts.where((c) => c.id != deletingUser.id).toList(),
          ),
        ),
      );
    }
  }
}
