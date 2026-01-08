import 'dart:typed_data';

import 'package:contacts/di/injector.dart';
import 'package:contacts/features/contacts/cubit/contacts_cubit.dart';
import 'package:contacts/features/contacts/data/contacts_repository.dart';
import 'package:contacts/features/contacts/usecases/create_user_usecase.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/create_contact_modal.dart';
import 'package:contacts/utils/helpers.dart';
import 'package:contacts/utils/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

mixin CreateContactModalMixin on State<CreateContactModal> {
  final ContactsRepository contactsRepository = getIt<ContactsRepository>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final ValueNotifier<bool> isSearchStateActiveNotifier = ValueNotifier(false);
  final ValueNotifier<XFile?> imageFileNotifier = ValueNotifier(null);
  final ValueNotifier<bool> isDoneButtonEnabledNotifier = ValueNotifier(false);
  final ValueNotifier<Uint8List?> imageBytesNotifier = ValueNotifier(null);

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNumberController.dispose();
    isSearchStateActiveNotifier.dispose();
    imageFileNotifier.dispose();
    isDoneButtonEnabledNotifier.dispose();
    imageBytesNotifier.dispose();
    super.dispose();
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

  void closeModal() {
    context.pop();
  }

  void clearInputs() {
    firstNameController.value = TextEditingValue.empty;
    lastNameController.value = TextEditingValue.empty;
    phoneNumberController.value = TextEditingValue.empty;
    imageBytesNotifier.value = null;
    imageFileNotifier.value = null;
  }

  void choosePhotoBtnHandler(BuildContext context) {
    showPhotoChooserBottomSheet(context, saveImageInfos);
  }

  void saveImageInfos(Uint8List imageBytes, XFile imageFile) {
    imageBytesNotifier.value = imageBytes;
    imageFileNotifier.value = imageFile;
    checkUserInfoFilled();
  }

  void doneBtnHandler() async {
    final contactsCubit = context.read<ContactsCubit>();
    String imageUrl = "";
    final XFile? imageFile = imageFileNotifier.value;
    if (imageFile != null) {
      final uploadResponse = await contactsRepository.uploadImage(imageFile);
      if (uploadResponse is Success) {
        imageUrl = (uploadResponse as Success).value;
      }
    }
    final CreateUserUsecase createUserUsecase = CreateUserUsecase(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phoneNumber: phoneNumberController.text,
      profileUrl: imageUrl,
    );
    closeModal();
    contactsCubit.createNewContact(createUserUsecase);
  }
}
