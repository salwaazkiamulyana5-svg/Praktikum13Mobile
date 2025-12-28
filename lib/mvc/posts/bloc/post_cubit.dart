import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/post_repository.dart';
import 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostRepository repository;

  PostCubit(this.repository) : super(PostInitial());

  Future<void> fetchPosts() async {
    emit(PostLoading());

    try {
      final posts = await repository.getPosts();
      emit(PostLoaded(posts));
    } catch (e) {
      emit(PostError('Gagal mengambil data'));
    }
  }
}
