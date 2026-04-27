import 'package:flutter/material.dart';
import 'services/api_services.dart';
import 'models/post_model.dart';
import 'dataPage.dart';

void main() {
  runApp((MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Posts",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: FutureBuilder<List<Post_Model>>(
        future: Post_ApiServices().getPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("Something went wrong!"),
            );
          }

          if (snapshot.hasData) {
            final finalPosts = snapshot.data!;

            return ListView.builder(
              itemCount: finalPosts.length,
              itemBuilder: (context, index) {
                final Post =finalPosts[index];
                return Padding(
                  padding: EdgeInsets.all(20),
                  child: GestureDetector(
                    onTap: () {
                    Navigator.push(context, 
                    MaterialPageRoute(builder: (context) => dataPage(posts: Post,),));
                    },

                    child: Expanded(child: Container(
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${Post.post_Title}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color: Colors.black),),
                          SizedBox(height: 10),
                          Text(
                            "${Post.post_Body}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),),

                  ),
                );
              },
            );
          }

          return Center(
            child: Text("No data"),
          );
        },
      ),
    );
  }
}

