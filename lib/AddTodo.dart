import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddTodo extends StatefulWidget {
  const AddTodo({super.key});

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
  }

  addtasktodatabase() async{
    final FirebaseAuth auth= FirebaseAuth.instance;
    final user = auth.currentUser;
    final uid = user!.uid;
    var time = DateTime.now(); 

    await FirebaseFirestore.instance.collection('tasks').doc(uid).collection('User Tasks').doc(time.toString()).set({
      'title':titleController.text,
      'description':descriptionController.text,
      'time':time.toString(),
    });

    Fluttertoast.showToast(msg: 'task addded sucessfully');

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add To Do'),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(13),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40,),
            Text('Add the task',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold
            ),
            
            ),

            SizedBox(height: 50,),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: Colors.cyanAccent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13)
                )
              ),
            ),
            SizedBox(height: 21,),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                labelStyle: TextStyle(color: Colors.greenAccent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            SizedBox(height: 35,),
            Container(
              width:double.infinity ,
              height: 50,
              child: ElevatedButton(
                onPressed: () async{
                  await addtasktodatabase();
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                }, 
                child: Text('Add To Do'),
                style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                padding: EdgeInsets.symmetric(horizontal: 100,vertical: 15),
                textStyle: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                )
              )
              
              ),
            )
          ],
        ),
      ),
    );
  }
}