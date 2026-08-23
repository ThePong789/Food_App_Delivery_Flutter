class AppUser {
  final String id;
  String fullName;
  String gender;
  String phone;
  String email;
  String password;
  String? profilePhoto;
  bool isAdmin;
  String accountStatus;

  AppUser({
    required this.id,
    required this.fullName,
    this.gender = 'Not specified',
    required this.phone,
    required this.email,
    required this.password,
    this.profilePhoto,
    this.isAdmin = false,
    this.accountStatus = 'Active',
  });
}
