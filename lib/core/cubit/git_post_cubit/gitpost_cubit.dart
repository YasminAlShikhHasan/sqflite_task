import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sqflite_database/core/model/handling_model.dart';
import 'package:sqflite_database/core/model/post_model.dart';
import 'package:sqflite_database/core/resource/core_service.dart';

part 'gitpost_state.dart';

class GitpostCubit extends Cubit<GitpostState> {
  GitpostCubit() : super(GitpostInitial());
  Future<void> gitPOst() async {
    emit(LoadingGetState());
    ResultModel result = await PostServicesImp().fetchPost();
    if (result is ListOf<PostModel>) {
      emit(GitPostSuccess(postes: result.data));
    } else {
      emit(GitPostFieled(message: "failed to get post"));
    }
  }
}
