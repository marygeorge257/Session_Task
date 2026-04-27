import 'package:flutter/material.dart';
import 'package:mary_heba/models/post_model.dart';
import 'package:dio/dio.dart';

class Post_ApiServices{
 final Dio dio=Dio();
 Future <List<Post_Model>>getPosts() async{
   try{
     final Response response =await dio.get("https://dummyjson.com/posts");
     Map<String,dynamic> data =response.data;
     List <dynamic> postJson=data['posts'];
     List<Post_Model> postLists=[];
     for(var postModel in postJson){
       postLists.add(Post_Model.fromJson(postModel));
     }
     return postLists;
   }
   catch (e){
     throw Exception(
       "Something went wrong!"
     );
   }
 }
}