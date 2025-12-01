import 'package:magic/utils/result.dart';

abstract class UserRepository {
  Future<Result<void>> updateUserName(String userName);
  Future<Result<void>> updateUserPhoto(String path);
}
