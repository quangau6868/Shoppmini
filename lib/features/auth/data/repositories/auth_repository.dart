import 'package:shopmini/features/auth/data/model/user_model.dart';
import 'package:shopmini/features/auth/data/services/auth_api_service.dart';

class AuthRepository {
  final AuthApiService api;

  AuthRepository(this.api);

  Future<void> register(UserModel user) {
    return api.register(user);
  }

  Future<bool> login(String username, String password) async {
    final users = await api.getUsers();
    return users.any(
          (u) => u.username == username && u.password == password,
    );
  }
}
