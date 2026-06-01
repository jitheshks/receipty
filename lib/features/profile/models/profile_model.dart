class ProfileModel {

  final String id;

  final String? name;

  final String? email;

  final String? avatarUrl;

  final String? bio;

  final String? profession;

  final DateTime? dob;

  final String? phoneNumber;

  final String? currencyPreference;

  final String? themePreference;

  const ProfileModel({

    required this.id,

    this.name,

    this.email,

    this.avatarUrl,

    this.bio,

    this.profession,

    this.dob,

    this.phoneNumber,

    this.currencyPreference,

    this.themePreference,
  });

  factory ProfileModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return ProfileModel(

      id: map['id'],

      name: map['name'],

      email: map['email'],

      avatarUrl: map['avatar_url'],

      bio: map['bio'],

      profession:
          map['profession'],

      dob:
          map['dob'] != null
              ? DateTime.parse(
                  map['dob'],
                )
              : null,

      phoneNumber:
          map['phone_number'],

      currencyPreference:
          map['currency_preference'],

      themePreference:
          map['theme_preference'],
    );
  }

  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'name': name,

      'email': email,

      'avatar_url': avatarUrl,

      'bio': bio,

      'profession':
          profession,

      'dob':
          dob?.toIso8601String(),

      'phone_number':
          phoneNumber,

      'currency_preference':
          currencyPreference,

      'theme_preference':
          themePreference,
    };
  }
}