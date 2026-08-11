import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:coffee_shop_app/src/constants/shared_preferences_keys.dart';
import 'package:coffee_shop_app/src/features/auth/application/auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/api_staff_auth_repository.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/dto/staff_auth_dto.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/staff_auth_repository.dart';
import 'package:coffee_shop_app/src/features/staff_auth/domain/staff_models.dart';

part 'staff_auth_service.g.dart';

class StaffAuthService {
  StaffAuthService(this._repository);

  final StaffAuthRepository _repository;
  StaffUser? _currentUser;

  final BehaviorSubject<AuthenticationStatus> _authSubject =
      BehaviorSubject<AuthenticationStatus>.seeded(
    AuthenticationStatus.unauthenticated,
  );

  Stream<AuthenticationStatus> get authStream => _authSubject.stream;
  AuthenticationStatus get currentAuthStatus => _authSubject.value;
  StaffUser? get currentUser => _currentUser;

  Future<void> login(StaffLoginDto dto) async {
    final token = await _repository.login(dto);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        SharedPreferencesKeys.staffAuthToken, token.accessToken);
    _currentUser = await _repository.getMe();
    _authSubject.add(AuthenticationStatus.authenticated);
  }

  Future<void> checkAndRestoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SharedPreferencesKeys.staffAuthToken);
    if (token != null && token.isNotEmpty) {
      _currentUser = await _repository.getMe();
      _authSubject.add(AuthenticationStatus.authenticated);
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SharedPreferencesKeys.staffAuthToken);
    _currentUser = null;
    _authSubject.add(AuthenticationStatus.unauthenticated);
  }

  void dispose() => _authSubject.close();
}

@Riverpod(keepAlive: true)
StaffAuthService staffAuthService(Ref ref) {
  final repository = ref.watch(staffAuthRepositoryProvider);
  return StaffAuthService(repository);
}
