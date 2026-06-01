import 'dart:io';

class EditProfileState {

  final DateTime selectedDate;

  final File? profileImage;

  const EditProfileState({

    required this.selectedDate,

    this.profileImage,
  });

  EditProfileState copyWith({

    DateTime? selectedDate,

    File? profileImage,
  }) {

    return EditProfileState(

      selectedDate:
          selectedDate ??
          this.selectedDate,

      profileImage:
          profileImage ??
          this.profileImage,
    );
  }
}