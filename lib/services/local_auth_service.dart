class LocalAuthService {
  static final Map<String, Map<String, String>> _users = {};

  static Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (_users.containsKey(email)) {
      throw 'User already exists';
    }
    
    _users[email] = {
      'name': name,
      'password': password,
      'email': email,
    };
    
    return true;
  }

  static Future<Map<String, String>?> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    if (!_users.containsKey(email)) {
      throw 'User not found';
    }
    
    if (_users[email]!['password'] != password) {
      throw 'Invalid password';
    }
    
    return _users[email];
  }

  static Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}