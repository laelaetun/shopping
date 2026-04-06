import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NextPage extends StatefulWidget {
  const NextPage({super.key});

  @override
  State<NextPage> createState() => _NextPageState();
}

class _NextPageState extends State<NextPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Next Page"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          color: Colors.amber,
         child:ElevatedButton.icon(onPressed: (){
          context.pop();
         }, label:Text("Another Page"),icon: Icon(Icons.abc),),
      ),),
    );
  }
}