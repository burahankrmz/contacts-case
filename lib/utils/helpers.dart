import 'dart:typed_data';

import 'package:contacts/constants/assets.dart';
import 'package:contacts/constants/color_palette.dart';
import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/features/contacts/presentation/contacts_screen/widgets/delete_contact_sheet.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/create_contact_modal.dart';
import 'package:contacts/features/contacts/presentation/create_contact_screen/widgets/add_photo_modal.dart';
import 'package:contacts/features/contacts/presentation/profile_contact_screen/profile_contact_modal.dart';
import 'package:contacts/routing/app_router.dart';
import 'package:contacts/utils/app_text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

List<ContactUser> sortContacts(List<ContactUser> contacts) => contacts
  ..sort(
    (aUser, bUser) =>
        aUser.fullNameLowerCase.compareTo(bUser.fullNameLowerCase),
  );

void showCreateContactModalBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    backgroundColor: Colors.white,
    builder: (context) {
      return SizedBox(
        height: MediaQuery.sizeOf(context).height - 42.h,
        child: CreateContactModal(),
      );
    },
  );
}

void showContactProfileBottomSheet(
  ContactUser contactUser, [
  bool? isInitialEditModeEnabled,
]) {
  final currentContext = AppRouter.navigatorKey.currentContext;
  if (currentContext != null) {
    if (currentContext.mounted) {
      showModalBottomSheet(
        context: currentContext,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.white,
        builder: (btmContext) {
          return SizedBox(
            height: MediaQuery.sizeOf(currentContext).height - 42.h,
            child: ProfileContactModal(
              contactUser: contactUser,
              initialEditModeEnabled: isInitialEditModeEnabled ?? false,
            ),
          );
        },
      );
    }
  }
}

void showPhotoChooserBottomSheet(BuildContext context, Function(Uint8List imageBytes, XFile imageFile) onImagePicked) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    backgroundColor: Colors.white,
    builder: (context) {
      return SizedBox(
        height: 242.h,
        width: MediaQuery.sizeOf(context).width,
        child: AddPhotoModal(
          cameraBtnPressed: () async {
            context.pop();
            pickImageHandler(ImageSource.camera, onImagePicked);
          },
          galleryBtnPressed: () async {
            context.pop();
            pickImageHandler(ImageSource.gallery, onImagePicked);
          },
        ),
      );
    },
  );
}

Future<void> pickImageHandler(ImageSource source, Function(Uint8List imageBytes, XFile imageFile) onImagePicked) async {
  final ImagePicker imagePicker = ImagePicker();
  try {
    final result = await imagePicker.pickImage(source: source, imageQuality: 50);
    if (result != null) {
      final imageBytes = await result.readAsBytes();
      onImagePicked(imageBytes, result);
    } else {
      debugPrint("There is no image selected");
    }
  } catch (e) {
    debugPrint(e.toString());
  }
}

void showDeleteContactBottomSheet(ContactUser contactUser) {
  final currentContext = AppRouter.navigatorKey.currentContext;
  if (currentContext != null) {
    if (currentContext.mounted) {
      showModalBottomSheet(
        context: currentContext,
        enableDrag: true,
        showDragHandle: true,
        backgroundColor: Colors.white,
        builder: (btmContext) {
          return DeleteContactSheet(contactUser: contactUser);
        },
      );
    }
  }
}

void showSuccessSnackBar(String text, [BuildContext? customContext]) {
  final currentContext = customContext ?? AppRouter.navigatorKey.currentContext;
  final snackBar = SnackBar(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
    content: Row(
      children: [
        SvgPicture.asset(Assets.doneCircle, width: 24.w, height: 24.w),
        SizedBox(width: 12.w),
        Text(
          text,
          style: AppTextTheme.titleMediumBold.copyWith(
            color: ColorPalette.success,
          ),
        ),
      ],
    ),
    backgroundColor: Colors.white,
    behavior: SnackBarBehavior.floating,
  );
  if (currentContext != null) {
    if (currentContext.mounted) {
      ScaffoldMessenger.of(currentContext).showSnackBar(snackBar);
    }
  }
}

void showSuccessSnackBarOnModalSheet(String text, BuildContext currentContext) {
  if (currentContext.mounted) {
    showTopSnackBar(
      Overlay.of(currentContext),
      Material(
        color: Colors.transparent,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              SvgPicture.asset(Assets.doneCircle, width: 24.w, height: 24.w),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  text,
                  style: AppTextTheme.titleMediumBold.copyWith(
                    color: ColorPalette.success,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      snackBarPosition: SnackBarPosition.bottom,
      displayDuration: Duration(seconds: 3),
      animationDuration: Duration(milliseconds: 400),
      reverseAnimationDuration: Duration(milliseconds: 400),
    );
  }
}

String _normalizeTurkishChars(String text) {
  const turkishChars = {
    'ı': 'i',
    'ğ': 'g',
    'ü': 'u',
    'ş': 's',
    'ö': 'o',
    'ç': 'c',
    'İ': 'i',
    'Ğ': 'g',
    'Ü': 'u',
    'Ş': 's',
    'Ö': 'o',
    'Ç': 'c',
  };

  String normalized = text.toLowerCase();
  turkishChars.forEach((turkish, english) {
    normalized = normalized.replaceAll(turkish, english);
  });

  return normalized;
}

List<ContactUser> searchContacts({
  required List<ContactUser> contacts,
  required String searchKey,
}) {
  if (searchKey.trim().isEmpty) {
    return contacts;
  }

  final searchWords = searchKey
      .trim()
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .map(_normalizeTurkishChars)
      .where((word) => word.isNotEmpty)
      .toList();

  if (searchWords.isEmpty) {
    return contacts;
  }

  return contacts.where((contact) {
    final fullName = '${contact.firstName} ${contact.lastName}';
    final normalizedFullName = _normalizeTurkishChars(fullName);

    return searchWords.every((word) => normalizedFullName.contains(word));
  }).toList();
}

bool areContactsSameById(List<ContactUser> cache, List<ContactUser> api) {
  if (cache.length != api.length) return false;

  final cacheIds = cache.map((e) => e.hashCode).toSet();
  final apiIds = api.map((e) => e.hashCode).toSet();

  return cacheIds.length == apiIds.length && cacheIds.containsAll(apiIds);
}
