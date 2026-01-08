// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ContactUserAdapter extends TypeAdapter<ContactUser> {
  @override
  final typeId = 0;

  @override
  ContactUser read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ContactUser(
      id: fields[0] as String,
      createdAt: fields[1] as String,
      firstName: fields[2] as String,
      lastName: fields[3] as String,
      phoneNumber: fields[4] as String,
      profileImageUrl: fields[5] as String,
      firstCharacter: fields[6] as String,
      isSavedDevice: fields[7] == null ? false : fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ContactUser obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.createdAt)
      ..writeByte(2)
      ..write(obj.firstName)
      ..writeByte(3)
      ..write(obj.lastName)
      ..writeByte(4)
      ..write(obj.phoneNumber)
      ..writeByte(5)
      ..write(obj.profileImageUrl)
      ..writeByte(6)
      ..write(obj.firstCharacter)
      ..writeByte(7)
      ..write(obj.isSavedDevice);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContactUserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
