import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_database/core/cubit/add_post_cubit/post_cubit.dart';
import 'package:sqflite_database/core/cubit/git_post_cubit/gitpost_cubit.dart';
import 'package:sqflite_database/view/add_post.dart';

class GetAllPost extends StatefulWidget {
  const GetAllPost({super.key});

  @override
  State<GetAllPost> createState() => _GetAllPost();
}

class _GetAllPost extends State<GetAllPost> {
  int id = 0;
  @override
  void setState(VoidCallback fn) {
    context.read<GitpostCubit>().gitPOst();
    super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xffFAC638),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPost()),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        centerTitle: true,
        title: Text("AllPost", style: TextStyle(fontFamily: 'Noto')),
        leading: Icon(Icons.menu, size: 30, color: Colors.black),
        actions: [Icon(Icons.search, size: 30, color: Colors.black)],
        shadowColor: Colors.grey,
        elevation: 1,
      ),
      body: BlocBuilder<GitpostCubit, GitpostState>(
        builder: (context, state) {
          if (state is GitPostSuccess) {
            return ListView.builder(
              itemCount: state.postes.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.white,
                  shadowColor: Colors.grey,
                  elevation: 2,
                  margin: EdgeInsets.all(20),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (state.postes[index].title),
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Noto',
                                ),
                                maxLines: 3,
                              ),
                              Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    state.postes[index].body,
                                    style: TextStyle(
                                      fontFamily: 'Noto',
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.topLeft,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: Colors.grey[100],
                                  ),
                                  onPressed: null,
                                  child: Text(
                                    "Design",
                                    style: TextStyle(
                                      fontFamily: 'Noto',
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                id = state.postes[index].id;
                              });
                              context.read<AddPostCubit>().deletePost(id: id);
                            },
                            child: Icon(
                              Icons.delete,
                              size: 20,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is LoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is GitPostFieled) {
            return Center(child: Text("Error>>>>>"));
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
