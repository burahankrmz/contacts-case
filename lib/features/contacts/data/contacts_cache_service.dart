import 'package:contacts/features/contacts/domain/contact_user.dart';
import 'package:contacts/utils/result.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

abstract class ContactsCacheRepository {
  Future<Box<String>> get searchKeyBox;
  Future<Result<void, Exception>> saveContacts(List<ContactUser> contacts);
  Future<Result<List<ContactUser>, Exception>> getContacts();
  Future<Result<void, Exception>> addContact(ContactUser contact);
  Future<Result<void, Exception>> updateContact(ContactUser contact);
  Future<Result<void, Exception>> deleteContact(String contactId);

  Future<Result<void, Exception>> saveSearchKey(String searchKey);
  Future<Result<void, Exception>> deleteSearchKey(String searchKey);
  Future<Result<void, Exception>> deleteAllSearchKeys();
}

final class ContactsCacheRepositoryImpl implements ContactsCacheRepository {
  static const String _boxName = 'contacts';
  static const String _searchKeysBoxName = 'searchKeys';

  const ContactsCacheRepositoryImpl();

  Future<Box<ContactUser>> get _contactsBox async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<ContactUser>(_boxName);
    }
    return Hive.openBox<ContactUser>(_boxName);
  }

  @override
  Future<Box<String>> get searchKeyBox async {
    if (Hive.isBoxOpen(_searchKeysBoxName)) {
      return Hive.box<String>(_searchKeysBoxName);
    }
    return Hive.openBox<String>(_searchKeysBoxName);
  }

  @override
  Future<Result<void, Exception>> saveContacts(
    List<ContactUser> contacts,
  ) async {
    try {
      final box = await _contactsBox;
      await box.clear();

      for (final c in contacts) {
        await box.put(c.id, c);
      }
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to save contacts to cache'));
    }
  }

  @override
  Future<Result<List<ContactUser>, Exception>> getContacts() async {
    try {
      final box = await _contactsBox;
      return Success(box.values.toList());
    } catch (e) {
      return Failure(Exception('Failed to read contacts from cache'));
    }
  }

  @override
  Future<Result<void, Exception>> addContact(ContactUser contact) async {
    try {
      final box = await _contactsBox;
      await box.put(contact.id, contact);
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to add contact to cache'));
    }
  }

  @override
  Future<Result<void, Exception>> updateContact(ContactUser contact) async {
    try {
      final box = await _contactsBox;
      await box.put(contact.id, contact);
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to update contact in cache'));
    }
  }

  @override
  Future<Result<void, Exception>> deleteContact(String contactId) async {
    try {
      final box = await _contactsBox;
      await box.delete(contactId);
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to delete contact from cache'));
    }
  }

  @override
  Future<Result<void, Exception>> saveSearchKey(String searchKey) async {
    try {
      final box = await searchKeyBox;

      final exists = box.values.contains(searchKey);
      if (!exists) {
        await box.add(searchKey);
      }
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to save search key'));
    }
  }

  @override
  Future<Result<void, Exception>> deleteSearchKey(String searchKey) async {
    try {
      final box = await searchKeyBox;

      final dynamic keyToDelete = box.keys.cast<dynamic>().firstWhere(
        (k) => box.get(k) == searchKey,
        orElse: () => null,
      );

      if (keyToDelete != null) {
        await box.delete(keyToDelete);
      }
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to delete search key'));
    }
  }

  @override
  Future<Result<void, Exception>> deleteAllSearchKeys() async {
    try {
      final box = await searchKeyBox;
      await box.clear();
      return Success(null);
    } catch (e) {
      return Failure(Exception('Failed to clear search keys'));
    }
  }
}
