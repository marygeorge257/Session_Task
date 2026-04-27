
import 'package:flutter/material.dart';
class Post_Model{
final int? post_Id;
final String ?post_Title;
final String ? post_Body;
Post_Model({this.post_Id, this.post_Title, this.post_Body});
factory Post_Model.fromJson(Map<String,dynamic>json){
  return Post_Model(
    post_Id: json["id"],
      post_Body: json["body"] ,
    post_Title: json["title"],
  );
}
}