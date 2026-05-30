import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  AppUser? user;
  String? token;
  bool isLoading = false;
  bool isLoadingSession = true;
  String? errorMessage;

  bool get isAuthenticated => token != null && user != null;

  Future<void> loadSession() async {
    isLoadingSession = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final data = await _api.postJson('/login', {
        'email': email,
        'password': password,
      });

      token = data['token'] as String;
      user = AppUser.fromJson(data['user'] as Map<String, dynamic>);

      isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to connect to the API.';
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final data = await _api.postJson('/register', {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': passwordConfirmation,
      });

      token = data['token'] as String;
      user = AppUser.fromJson(data['user'] as Map<String, dynamic>);

      isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Unable to connect to the API.';
    }

    isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    final currentToken = token;
    token = null;
    user = null;
    notifyListeners();

    if (currentToken != null) {
      try {
        await _api.postJson('/logout', {}, token: currentToken);
      } catch (_) {
        return;
      }
    }
  }
}
