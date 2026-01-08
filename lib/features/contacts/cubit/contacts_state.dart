part of 'contacts_cubit.dart';

sealed class ContactsState extends Equatable {
  const ContactsState();

  @override
  List<Object> get props => [];
}

final class ContactsInitial extends ContactsState {}

final class ContactsLoading extends ContactsState {}

final class ContactsLoaded extends ContactsState {
  final List<ContactUser> contacts;
  final List<ContactUser> deviceContacts;
  final ContactPageStates pageState;

  const ContactsLoaded({
    required this.contacts,
    required this.deviceContacts,
    required this.pageState,
  });

  ContactsLoaded copyWith({
    List<ContactUser>? contacts,
    List<ContactUser>? deviceContacts,
    ContactPageStates? pageState,
  }) {
    return ContactsLoaded(
      contacts: contacts ?? this.contacts,
      deviceContacts: deviceContacts ?? this.deviceContacts,
      pageState: pageState ?? this.pageState,
    );
  }

  @override
  List<Object> get props => [contacts, deviceContacts, pageState];
}

final class ContactsError extends ContactsState {
  final Exception exception;
  const ContactsError({required this.exception});
}
