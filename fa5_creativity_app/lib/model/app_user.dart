class AppUser {
  AppUser({
    required this.username,
    required this.password,
    required this.firstName,
    required this.lastName,
  }) : uuid = DateTime.now().microsecondsSinceEpoch.toString(),
       createdDate = DateTime.now().toIso8601String();

  AppUser.fromData({
    required this.uuid,
    required this.username,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.createdDate,
  });

  final String uuid;
  final String createdDate;
  final String username;
  final String password;
  final String firstName;
  final String lastName;

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'createdDate': createdDate,
      'username': username,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
    };
  }

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser.fromData(
      uuid: json['uuid'] ?? DateTime.now().microsecondsSinceEpoch.toString(),
      createdDate: json['createdDate'] ?? DateTime.now().toIso8601String(),
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
    );
  }
}
