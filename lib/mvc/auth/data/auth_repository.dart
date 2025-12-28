import '../../../core/dio_client.dart';
import 'login_response.dart';

class AuthRepository {
  Future<LoginResponse> login(String email, String password) async {
    final response = await DioClient.dio.post(
      '/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    return LoginResponse.fromJson(response.data);
  }
}
