import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sqflite_database/core/model/add_post_model.dart';
import 'package:sqflite_database/core/model/handling_model.dart';
import 'package:sqflite_database/core/resource/core_service.dart';

part 'post_state.dart';

class AddPostCubit extends Cubit<PostState> {
  AddPostCubit() : super(PostInitial());

  Future<void> addPost({required AddPostModel}) async {
    ResultModel result = await PostServicesImp().addPost(AddPostModel);
    if (result is SuccessModel) {
      emit(AddPostSuccess());
    } else {
      emit(AddPostFieled(message: "failed to add post"));
    }
  }

  Future<void> deletePost({required int id}) async {
    ResultModel result = await PostServicesImp().deletePost(id);
    if (result is SuccessModel) {
      emit(DeletePostSuccess());
    } else {
      emit(DeletePostFailed());
    }
  }
}
