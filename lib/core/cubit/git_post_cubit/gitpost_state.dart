part of 'gitpost_cubit.dart';

@immutable
sealed class GitpostState {}

final class GitpostInitial extends GitpostState {}

final class GitPostSuccess extends GitpostState {
  final List<PostModel> postes;

  GitPostSuccess({required this.postes});
}


final class GitPostFieled extends GitpostState {
  final String message;

  GitPostFieled({required this.message});
}

final class LoadingGetState extends GitpostState {}
