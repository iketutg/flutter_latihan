import 'package:flutter_latihan/full/user_model.dart';

class AuthResponse {
  final bool success;
  final String message;
  final User? user;

  AuthResponse({required this.success, required this.message, this.user});
}
