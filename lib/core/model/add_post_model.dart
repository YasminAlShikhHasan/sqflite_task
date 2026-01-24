// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:sqflite_database/core/model/handling_model.dart';

class AddPostModel extends ResultModel {
  String title;
  String body;
  AddPostModel({
    required this.title,
    required this.body,
  });

  AddPostModel copyWith({
    String? title,
    String? body,
  }) {
    return AddPostModel(
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'body': body,
    };
  }

  factory AddPostModel.fromMap(Map<String, dynamic> map) {
    return AddPostModel(
      title: map['title'] as String,
      body: map['body'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AddPostModel.fromJson(String source) => AddPostModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'AddPostModel(title: $title, body: $body)';

  @override
  bool operator ==(covariant AddPostModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.title == title &&
      other.body == body;
  }

  @override
  int get hashCode => title.hashCode ^ body.hashCode;
}
