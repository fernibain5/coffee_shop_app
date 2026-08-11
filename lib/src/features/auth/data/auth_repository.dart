import 'package:coffee_shop_app/src/features/auth/data/dto/auth_dto.dart';
import 'package:coffee_shop_app/src/features/auth/domain/auth_models.dart';

abstract class AuthRepository {
  Future<Customer> register(RegisterDto dto);
  Future<AuthToken> login(LoginDto dto);
}
