import '../../../core/dio_client.dart';
import 'post_model.dart';

class PostRepository {
  Future<List<PostModel>> getPosts() async {
    final response = await DioClient.dio.get('/posts');

    return (response.data as List)
        .map((e) => PostModel.fromJson(e))
        .toList();
  }
}
