import 'core/dio_client.dart';

Future<void> testLogin() async {
  try {
    final response = await DioClient.dio.post(
      '/login',
      data: {
        'email': 'salwaazkiamulyana@gmail.com',
        'password': 'password123',
      },
    );

    print(response.data);
  } catch (e) {
    print(e);
  }
}
