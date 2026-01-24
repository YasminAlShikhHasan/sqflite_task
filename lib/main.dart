import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_database/core/cubit/add_post_cubit/post_cubit.dart';
import 'package:sqflite_database/core/cubit/git_post_cubit/gitpost_cubit.dart';
import 'package:sqflite_database/view/add_post.dart';
import 'package:sqflite_database/view/get_all_post.dart';

void main() {
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GitpostCubit()..gitPOst(),
        ),
        BlocProvider(
          create: (context) => AddPostCubit(),
        ),
      ],
    
      child: MaterialApp(debugShowCheckedModeBanner: false, home: GetAllPost(),
      routes: {'addProduct': (context)=>AddPost() },),
    );
  }
}
