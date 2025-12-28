import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/auth_repository.dart';
import 'auth_state.dart';
import '../../../core/dio_client.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final result = await repository.login(email, password);

      DioClient.dio.options.headers['Authorization'] =
          'Bearer ${result.accessToken}';

      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError('Login gagal'));
    }
  }
}
