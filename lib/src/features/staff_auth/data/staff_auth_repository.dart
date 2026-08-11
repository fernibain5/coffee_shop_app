import 'package:coffee_shop_app/src/features/staff_auth/data/dto/staff_auth_dto.dart';
import 'package:coffee_shop_app/src/features/staff_auth/domain/staff_models.dart';

abstract class StaffAuthRepository {
  Future<StaffToken> login(StaffLoginDto dto);
  Future<StaffUser> getMe();
}
