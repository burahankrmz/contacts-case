part of 'contact_profile_cubit.dart';

final class ContactProfileState extends Equatable {
  final ContactUser contactUser;
  final ContactPageStates pageState;

  const ContactProfileState({
    required this.contactUser,
    required this.pageState,
  });

  ContactProfileState copyWith({
    ContactUser? contactUser,
    ContactPageStates? pageState,
  }) {
    return ContactProfileState(
      contactUser: contactUser ?? this.contactUser,
      pageState: pageState ?? this.pageState,
    );
  }

  @override
  List<Object> get props => [contactUser, pageState];
}
