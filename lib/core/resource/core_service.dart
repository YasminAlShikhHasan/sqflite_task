import 'package:dio/dio.dart';
import 'package:sqflite_database/core/model/add_post_model.dart';
import 'package:sqflite_database/core/model/handling_model.dart';
import 'package:sqflite_database/core/model/post_model.dart';
import 'package:sqflite_database/core/resource/header.dart';

class Services {
  Dio dio = Dio();
  late Response response;
  String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
}

abstract class Postservice extends Services {
  Future<ResultModel> fetchPost();
  Future<ResultModel> addPost(AddPostModel post);
  Future<ResultModel> deletePost(int id);
}

class PostServicesImp extends Postservice {
  @override
  Future<ResultModel> addPost(AddPostModel post) async {
    try {
      response = await dio.post(
        baseUrl,
        data: post.toMap(),
        options: HeaderConfig.getHeader(),
      );
      if (response.statusCode == 201) {
        return SuccessModel(message: "sucess");
      } else {
        return ErrorModel(message: "the statusCode is not 201");
      }
    } on DioException catch (e) {
      return ExceptionModel(message: "${e.message}");
    }
  }

  @override
  Future<ResultModel> fetchPost() async {
    try {
      response = await dio.get(baseUrl, options: HeaderConfig.getHeader());
      if (response.statusCode == 200) {
        final List<PostModel> posts = (response.data as List)
            .map((e) => PostModel.fromMap(e))
            .toList();
        return ListOf(data: posts);
      } else {
        print("error");
        return ErrorModel(message: "the statuscode is not 200");
      }
    } on DioException catch (e) {
      print(e.message);
      return ExceptionModel(message: "${e.message}");
    }
  }

  @override
  Future<ResultModel> deletePost(int id) async {
    try {
      response = await dio.delete(
        baseUrl + "/$id",
        options: HeaderConfig.getHeader(),
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        return SuccessModel(message: "sucess");
      } else {
        return ErrorModel(message: "the statusCode is not 201");
      }
    } on DioException catch (e) {
      return ExceptionModel(message: "${e.message}");
    }
  }
}
