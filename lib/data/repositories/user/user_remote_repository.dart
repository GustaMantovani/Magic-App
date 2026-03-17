import 'package:magic/data/repositories/user/user_repository.dart';
import 'package:magic/data/services/auth_api_service.dart';
import 'package:magic/domain/models/user.dart';
import 'package:magic/utils/result.dart';

class UserRemoteRepository extends UserRepository {
  final AuthApiService _authApiService;
  UserRemoteRepository(this._authApiService);

  @override
  Future<Result<void>> updateUserName(String userName) async {
    var result = await _authApiService.updateUserName(userName);

    switch (result) {
      case Ok<void>():
        break;
      case Error<void>():
        return result;
    }

    User().displayName = userName;

    return Ok(null);
  }

  @override
  Future<Result<void>> updateUserPhoto(String path) async {
    var result = await _authApiService.updateUserPhoto(path);

    switch (result) {
      case Ok<void>():
        break;
      case Error<void>():
        return result;
    }

    User().photoUrl = path;

    return Ok(null);
  }
}
