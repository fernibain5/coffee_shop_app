import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:coffee_shop_app/src/constants/shared_preferences_keys.dart';
import 'package:coffee_shop_app/src/features/auth/data/api_auth_repository.dart';
import 'package:coffee_shop_app/src/features/auth/data/auth_repository.dart';
import 'package:coffee_shop_app/src/features/auth/data/dto/auth_dto.dart';

part 'auth_service.g.dart';

enum AuthenticationStatus { unauthenticated, authenticated }

class AuthService {
  AuthService(this._repository);

  final AuthRepository _repository;

  final BehaviorSubject<AuthenticationStatus> _authSubject =
      BehaviorSubject<AuthenticationStatus>.seeded(
    AuthenticationStatus.unauthenticated,
  );

  Stream<AuthenticationStatus> get authStream => _authSubject.stream;
  AuthenticationStatus get currentAuthStatus => _authSubject.value;

  Future<void> login(LoginDto dto) async {
    final token = await _repository.login(dto);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(SharedPreferencesKeys.authToken, token.accessToken);
    _authSubject.add(AuthenticationStatus.authenticated);
  }

  Future<void> register(RegisterDto dto) async {
    await _repository.register(dto);
    final token = await _repository.login(
      LoginDto(
        tenantSlug: dto.tenantSlug,
        email: dto.email,
        password: dto.password,
      ),
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(SharedPreferencesKeys.authToken, token.accessToken);
    _authSubject.add(AuthenticationStatus.authenticated);
  }

  Future<void> checkAndRestoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SharedPreferencesKeys.authToken);
    if (token != null) {
      _authSubject.add(AuthenticationStatus.authenticated);
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SharedPreferencesKeys.authToken);
    _authSubject.add(AuthenticationStatus.unauthenticated);
  }

  void dispose() => _authSubject.close();
}

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthService(repository);
}
