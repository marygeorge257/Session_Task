import 'package:flutter/material.dart';
import 'models/post_model.dart';
class dataPage extends StatelessWidget {
  final Post_Model posts;
  const dataPage({super.key,required this.posts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("Post Details ",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,color: Colors.white),),
      ),
      body: Padding(
          padding: EdgeInsetsGeometry.all(15),
      child: Column(

        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.purple[200],

            ),
            child: Text(posts.post_Title??"",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.black),),
          ),
          SizedBox(height: 20,),
          Center(
            child:
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.grey[400],
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(posts.post_Body??"No data",style: TextStyle(color: Colors.black87,fontSize: 15,fontWeight: FontWeight.bold),),
          ),
          )
        ],

      ),
      )
    );
  }
}
