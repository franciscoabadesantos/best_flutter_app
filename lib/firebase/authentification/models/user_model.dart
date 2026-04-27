class UserModel {
  final String? id;
  final String? name;
  final String? email;
  final String? phoneNumber;
  final String? password;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  toJason() {
    return {
      "Name": name,
      "Email": email,
      "Phone": phoneNumber,
      "Pasword": password,
    };
  }
}
