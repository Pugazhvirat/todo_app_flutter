import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    return UserModel(uid: "1", email: email);
  }

  @override
  Future<UserModel> register(String email, String password) async {
    return UserModel(uid: "1", email: email);
  }
}
