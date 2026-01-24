part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostInitial extends PostState {}

final class AddPostSuccess extends PostState {}

final class AddPostFieled extends PostState {
   final String message;

  AddPostFieled({required this.message});
}

final class LoadingState extends PostState {}
final class DeletePostSuccess extends PostState{}
final class DeletePostFailed extends PostState{}

