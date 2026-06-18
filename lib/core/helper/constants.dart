class UserInformation {
  String? id;
  String? fullName;
  String? email;
  String? facultyId;
  String? phoneNumber;
  String? role;

  UserInformation._();

  static final UserInformation _instance = UserInformation._();

  factory UserInformation() {
    return _instance;
  }

  void updateUserInformation({
    String? id,
    String? fullName,
    String? email,
    String? facultyId,
    String? phoneNumber,
    String? role,
  }) {
    this.id = id;
    this.fullName = fullName;
    this.email = email;
    this.facultyId = facultyId;
    this.phoneNumber = phoneNumber;
    this.role = role;
  }
}

const BASE_URL = 'https://api-popcors.hossamohsen.me';
