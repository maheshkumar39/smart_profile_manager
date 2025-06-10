class Profile {
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? profileImagePath;

  Profile({this.fullName, this.email, this.phoneNumber, this.profileImagePath});

  factory Profile.fromMap(Map<String, String?> map) {
    return Profile(
      fullName: map['fullName']?.trim(),
      email: map['email']?.trim(),
      phoneNumber: map['phoneNumber']?.trim(),
      profileImagePath: map['profileImagePath'],
    );
  }

  Map<String, String?> toMap() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImagePath': profileImagePath,
    };
  }

  bool get isEmpty {
    return (fullName == null || fullName!.isEmpty) &&
        (email == null || email!.isEmpty) &&
        (phoneNumber == null || phoneNumber!.isEmpty) &&
        (profileImagePath == null || profileImagePath!.isEmpty);
  }

  Profile copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profileImagePath,
  }) {
    return Profile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }

  bool isValid() {
    if (fullName == null || fullName!.length < 2) return false;
    if (email == null ||
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email!))
      return false;
    if (phoneNumber == null ||
        phoneNumber!.length < 10 ||
        !RegExp(r'^\d+$').hasMatch(phoneNumber!))
      return false;
    return true;
  }
}
