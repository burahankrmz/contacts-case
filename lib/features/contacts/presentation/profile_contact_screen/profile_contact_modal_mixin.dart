import 'dart:typed_data';

import 'package:contacts/di/injector.dart';
import 'package:contacts/enums/contact_page_states.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/data/contacts_repository.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/cubit/contact_profile_cubit.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/profile_contact_modal.dart';
import 'package:contacts/features/contacts/usecases/update_user_usecase.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:contacts/utils/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

mixin ProfileContactModalMixin on State<ProfileContactModal> {
  final ContactsRepository contactsRepository = getIt<ContactsRepository>();
  late final ContactProfileCubit contactProfileCubit;
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController phoneNumberController;
  final ValueNotifier<XFile?> imageFileNotifier = ValueNotifier(null);
  String imageUrl = "";
  final ValueNotifier<bool> isDoneButtonEnabledNotifier = ValueNotifier(false);
  final ValueNotifier<Uint8List?> imageBytesNotifier = ValueNotifier(null);

  @override
  void initState() {
    firstNameController = TextEditingController(
      text: widget.contactUser.firstName,
    );
    lastNameController = TextEditingController(
      text: widget.contactUser.lastName,
    );
    phoneNumberController = TextEditingController(
      text: widget.contactUser.phoneNumber,
    );
    imageUrl = widget.contactUser.profileImageUrl;
    super.initState();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNumberController.dispose();
    imageFileNotifier.dispose();
    isDoneButtonEnabledNotifier.dispose();
    imageBytesNotifier.dispose();
    super.dispose();
  }

  void initTextFields() {
    firstNameController.value = TextEditingValue(
      text: widget.contactUser.firstName,
    );
    lastNameController.value = TextEditingValue(
      text: widget.contactUser.lastName,
    );
    phoneNumberController.value = TextEditingValue(
      text: widget.contactUser.phoneNumber,
    );
  }

  void checkUserInfoFilled() {
    if (firstNameController.text.isNotEmpty &&
        lastNameController.text.isNotEmpty &&
        phoneNumberController.text.isNotEmpty) {
      isDoneButtonEnabledNotifier.value = true;
    } else {
      isDoneButtonEnabledNotifier.value = false;
    }
  }

  void choosePhotoBtnHandler(BuildContext context) {
    showPhotoChooserBottomSheet(context, saveImageInfos);
  }

  void closeModal() {
    context.pop();
  }

  void saveImageInfos(Uint8List imageBytes, XFile imageFile) {
    imageBytesNotifier.value = imageBytes;
    imageFileNotifier.value = imageFile;
    doneBtnHandler(
      widget.contactUser,
      showMessage: false,
      changePageState: false,
    );
  }

  void deleteBtnHandler(ContactUser deletingUser) async {
    context.pop();
    showDeleteContactBottomSheet(deletingUser);
  }

  void editBtnHandler() async {
    contactProfileCubit.changePageState(ContactPageStates.contactEditing);
  }

  void cancelBtnHandler() async {
    initTextFields();
    contactProfileCubit.changePageState(ContactPageStates.contactProfile);
  }

  Future<void> doneBtnHandler(
    ContactUser updatingUser, {
    bool showMessage = true,
    bool changePageState = true,
  }) async {
    if (changePageState) {
    }
    final contactsCubit = context.read<ContactsCubit>();
    final XFile? imageFile = imageFileNotifier.value;
    if (imageFile != null) {
      final uploadResponse = await contactsRepository.uploadImage(imageFile);
      if (uploadResponse is Success) {
        imageUrl = (uploadResponse as Success).value;
      }
    }
    final UpdateUserUsecase updateUserUsecase = UpdateUserUsecase(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phoneNumber: phoneNumberController.text,
      profileUrl: imageUrl,
    );
    if(changePageState) {
      closeModal();
      contactProfileCubit.changePageState(ContactPageStates.contactProfile);
    }
    contactsCubit.updateContact(
      updatingUser,
      updateUserUsecase,
      showMessage: showMessage,
    );
  }
}
