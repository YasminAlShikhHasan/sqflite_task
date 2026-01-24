import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_database/core/cubit/add_post_cubit/post_cubit.dart';
import 'package:sqflite_database/core/model/add_post_model.dart';

class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

GlobalKey<FormState> key = GlobalKey();
TextEditingController title = TextEditingController();
TextEditingController body = TextEditingController();

class _AddPostState extends State<AddPost> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        centerTitle: true,
        title: Text(
          "New Post",
          style: TextStyle(fontFamily: 'Noto', fontSize: 14),
        ),
      ),
      body: Form(
        key: key,
        child: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,

                child: Text(
                  "Title",
                  style: TextStyle(
                    fontFamily: 'Noto',
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
              TextFormField(
                controller: title,
                decoration: InputDecoration(
                  hintText: "Enter post title...",
                  hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  fillColor: Colors.grey[100],
                  filled: true,

                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Body",
                    style: TextStyle(
                      fontFamily: 'Noto',
                      fontSize: 12,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
              TextFormField(
                controller: body,
                maxLines: 15,
                decoration: InputDecoration(
                  hintText: "Write your content here...",
                  hintStyle: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  fillColor: Colors.grey[100],
                  filled: true,

                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: BlocConsumer<AddPostCubit, PostState>(
                    listener: (context, state) {
                      if (state is AddPostSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green,
                            content: Text(
                              "The post is aded",
                              style: TextStyle(
                                fontFamily: 'Noto',
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.red,
                            content: Text(
                              "Error........",
                              style: TextStyle(
                                fontFamily: 'Noto',
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      }
                    },

                    builder: (context, state) {
                      if (state is PostInitial) {
                        return InkWell(
                          onTap: () {
                            context.read<AddPostCubit>().addPost(
                              AddPostModel: AddPostModel(
                                title: title.text,
                                body: body.text,
                              ),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xffFAC638),
                            ),
                            child: Center(
                              child: Text(
                                "Save Post",
                                style: TextStyle(
                                  fontFamily: 'Noto',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      } else if (state is LoadingState) {
                        return Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            color: Color(0xffFAC638),
                          ),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      } else {
                        return InkWell(
                          onTap: (){
                             context.read<AddPostCubit>().addPost(
                              AddPostModel: AddPostModel(
                                title: title.text,
                                body: body.text,
                              ),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xffFAC638),
                            ),
                            child: Center(
                              child: Text(
                                "Save Post",
                                style: TextStyle(
                                  fontFamily: 'Noto',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
