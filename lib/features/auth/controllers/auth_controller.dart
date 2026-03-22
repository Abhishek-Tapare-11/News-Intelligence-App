import 'package:flutter_riverpod/legacy.dart';
import '../data/datasources/auth_local_datasource.dart';

final authControllerProvider = StateNotifierProvider<AuthController, bool>((ref) {
  return AuthController(ref.read(authLocalDataSourceProvider));
});

class AuthController extends StateNotifier<bool> {
  final AuthLocalDataSource _ds;
  AuthController(this._ds) : super(false) {
    _checkLogin();
  }

  Future<void> _checkLogin() async => state = await _ds.isLoggedIn();

  Future<void> login(String email) async {
  print("LOGIN CALLED with email: $email");

  if (!email.contains('@')) {
    print("→ Invalid email format");
    throw Exception('Please enter a valid email address');
  }

  try {
    print("→ Saving login state to Hive...");
    await _ds.login(); 
    print("→ Hive save completed successfully");
    
    state = true;
    print("→ Auth state CHANGED to true");
  } catch (e) {
    print("→ Hive error during login: $e");
    rethrow; 
  }
}

  Future<void> logout() async {
    await _ds.logout();
    state = false;
  }
}