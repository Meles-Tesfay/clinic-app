// Auth Feature - Domain Models
class AuthUser {
  final String uid;
  final String email;
  final String name;
  final String phone;

  const AuthUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.phone,
  });
}
