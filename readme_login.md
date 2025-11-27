// pubspec.yaml dependencies:
// sqflite: ^2.3.0
// path: ^1.8.3
// crypto: ^3.0.3

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

// ========== DATABASE HELPER ==========
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('users.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

// ========== USER MODEL ==========
class User {
  final int? id;
  final String username;
  final String email;
  final String password;
  final String createdAt;

  User({
    this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'password': password,
      'created_at': createdAt,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      email: map['email'],
      password: map['password'],
      createdAt: map['created_at'],
    );
  }
}

// ========== AUTH RESPONSE ==========
class AuthResponse {
  final bool success;
  final String message;
  final User? user;

  AuthResponse({
    required this.success,
    required this.message,
    this.user,
  });
}

// ========== FORM CONTROLLER ==========
class AuthController {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Hash password menggunakan SHA-256
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Validasi email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // ========== REGISTER ==========
  Future<AuthResponse> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      // Validasi input kosong
      if (username.isEmpty || email.isEmpty || password.isEmpty) {
        return AuthResponse(
          success: false,
          message: 'Semua field harus diisi!',
        );
      }

      // Validasi panjang username
      if (username.length < 3) {
        return AuthResponse(
          success: false,
          message: 'Username minimal 3 karakter!',
        );
      }

      // Validasi format email
      if (!_isValidEmail(email)) {
        return AuthResponse(
          success: false,
          message: 'Format email tidak valid!',
        );
      }

      // Validasi panjang password
      if (password.length < 6) {
        return AuthResponse(
          success: false,
          message: 'Password minimal 6 karakter!',
        );
      }

      // Validasi konfirmasi password
      if (password != confirmPassword) {
        return AuthResponse(
          success: false,
          message: 'Password dan konfirmasi password tidak cocok!',
        );
      }

      final db = await _dbHelper.database;

      // Cek username sudah ada atau belum
      final usernameCheck = await db.query(
        'users',
        where: 'username = ?',
        whereArgs: [username],
      );

      if (usernameCheck.isNotEmpty) {
        return AuthResponse(
          success: false,
          message: 'Username sudah terdaftar!',
        );
      }

      // Cek email sudah ada atau belum
      final emailCheck = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [email],
      );

      if (emailCheck.isNotEmpty) {
        return AuthResponse(
          success: false,
          message: 'Email sudah terdaftar!',
        );
      }

      // Hash password dan simpan user
      final hashedPassword = _hashPassword(password);
      final user = User(
        username: username,
        email: email,
        password: hashedPassword,
        createdAt: DateTime.now().toIso8601String(),
      );

      await db.insert('users', user.toMap());

      return AuthResponse(
        success: true,
        message: 'Registrasi berhasil! Silakan login.',
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Error: ${e.toString()}',
      );
    }
  }

  // ========== LOGIN ==========
  Future<AuthResponse> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    try {
      // Validasi input kosong
      if (usernameOrEmail.isEmpty || password.isEmpty) {
        return AuthResponse(
          success: false,
          message: 'Username/Email dan password harus diisi!',
        );
      }

      final db = await _dbHelper.database;
      final hashedPassword = _hashPassword(password);

      // Cari user berdasarkan username atau email
      final result = await db.query(
        'users',
        where: '(username = ? OR email = ?) AND password = ?',
        whereArgs: [usernameOrEmail, usernameOrEmail, hashedPassword],
      );

      if (result.isEmpty) {
        return AuthResponse(
          success: false,
          message: 'Username/Email atau password salah!',
        );
      }

      final user = User.fromMap(result.first);

      return AuthResponse(
        success: true,
        message: 'Login berhasil!',
        user: user,
      );
    } catch (e) {
      return AuthResponse(
        success: false,
        message: 'Error: ${e.toString()}',
      );
    }
  }

  // ========== GET ALL USERS (untuk testing) ==========
  Future<List<User>> getAllUsers() async {
    final db = await _dbHelper.database;
    final result = await db.query('users');
    return result.map((map) => User.fromMap(map)).toList();
  }

  // ========== DELETE USER ==========
  Future<bool> deleteUser(int id) async {
    try {
      final db = await _dbHelper.database;
      await db.delete(
        'users',
        where: 'id = ?',
        whereArgs: [id],
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}

// ========== CONTOH PENGGUNAAN ==========
/*

// Di dalam StatefulWidget atau Controller

final AuthController _authController = AuthController();

// REGISTER
void handleRegister() async {
  final response = await _authController.register(
    username: usernameController.text,
    email: emailController.text,
    password: passwordController.text,
    confirmPassword: confirmPasswordController.text,
  );

  if (response.success) {
    // Navigasi ke halaman login
    print(response.message);
  } else {
    // Tampilkan error
    print(response.message);
  }
}

// LOGIN
void handleLogin() async {
  final response = await _authController.login(
    usernameOrEmail: usernameController.text,
    password: passwordController.text,
  );

  if (response.success) {
    // Simpan session dan navigasi ke home
    print('Welcome ${response.user!.username}');
  } else {
    // Tampilkan error
    print(response.message);
  }
}

*/